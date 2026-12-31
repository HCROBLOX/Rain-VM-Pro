Add-Type -AssemblyName PresentationFramework, PresentationCore, WindowsBase, System.Windows.Forms
$ErrorActionPreference = 'Stop'
$goc0 = Join-Path $env:APPDATA 'RainVM'
New-Item -ItemType Directory -Force $goc0 | Out-Null
$kho = Join-Path $goc0 'vms.json'
$nhatky = Join-Path $goc0 'rainvm.log'
$vi = [Windows.MessageBox]::Show("Dùng tiếng Việt?`nYes = Tiếng Việt, No = English", 'Rain VM', 'YesNo') -eq 'Yes'
function L($a, $b) { if ($vi) { $a } else { $b } }
function Log($s) { Add-Content -LiteralPath $nhatky -Encoding UTF8 -Value ("{0:yyyy-MM-dd HH:mm:ss}  {1}" -f (Get-Date), $s) }
function Hoi($s) { [Windows.MessageBox]::Show($s, 'Rain VM', 'YesNo', 'Warning') -eq 'Yes' }
function Bao($s) { [void][Windows.MessageBox]::Show($s, 'Rain VM') }

[xml]$x = @'
<Window xmlns="http://schemas.microsoft.com/winfx/2006/xaml/presentation" xmlns:x="http://schemas.microsoft.com/winfx/2006/xaml"
 Title="Rain VM" Width="980" Height="740" MinWidth="760" MinHeight="560" WindowStartupLocation="CenterScreen" Background="{DynamicResource Nen}" Foreground="{DynamicResource Chu}" FontFamily="Segoe UI" FontSize="14">
 <Window.Resources>
  <SolidColorBrush x:Key="Nen" Color="#0B1F4D"/><SolidColorBrush x:Key="Chu" Color="#FFFFFF"/><SolidColorBrush x:Key="The" Color="#12306E"/>
  <Style TargetType="ComboBox"><Setter Property="Foreground" Value="#0B1F4D"/></Style>
  <Style TargetType="PasswordBox"><Setter Property="Padding" Value="5,3"/></Style>
  <Style TargetType="TextBlock"><Setter Property="Margin" Value="0,8,0,3"/></Style>
  <Style TargetType="RadioButton"><Setter Property="Foreground" Value="{DynamicResource Chu}"/><Setter Property="Margin" Value="0,0,16,0"/></Style>
  <Style TargetType="TextBox"><Setter Property="Padding" Value="5,3"/><Setter Property="Background" Value="#EAF2FF"/><Setter Property="Foreground" Value="#0B1F4D"/></Style>
  <Style TargetType="Button"><Setter Property="Background" Value="#2563EB"/><Setter Property="Foreground" Value="White"/><Setter Property="Padding" Value="12,6"/><Setter Property="Margin" Value="0,0,6,6"/><Setter Property="Cursor" Value="Hand"/>
   <Setter Property="Template"><Setter.Value><ControlTemplate TargetType="Button">
    <Border x:Name="b" CornerRadius="8" Background="{TemplateBinding Background}" Padding="{TemplateBinding Padding}"><ContentPresenter HorizontalAlignment="Center" VerticalAlignment="Center"/></Border>
    <ControlTemplate.Triggers><Trigger Property="IsMouseOver" Value="True"><Setter TargetName="b" Property="Opacity" Value="0.85"/></Trigger></ControlTemplate.Triggers>
   </ControlTemplate></Setter.Value></Setter></Style>
 </Window.Resources>
 <DockPanel Margin="18">
  <StackPanel DockPanel.Dock="Bottom" Margin="0,10,0,0"><ProgressBar x:Name="chay" Visibility="Hidden" Height="6" Foreground="#60A5FA"/><TextBlock x:Name="tt" TextWrapping="Wrap"/></StackPanel>
  <Grid x:Name="than">
   <Grid.ColumnDefinitions><ColumnDefinition/><ColumnDefinition Width="20"/><ColumnDefinition/></Grid.ColumnDefinitions>
   <DockPanel><StackPanel DockPanel.Dock="Bottom">
    <CheckBox x:Name="tudong" Margin="0,12,0,0" Foreground="{DynamicResource Chu}"/>
    <StackPanel x:Name="khung" Visibility="Collapsed"><TextBlock x:Name="t_user"/><TextBox x:Name="user" Text="rain"/><TextBlock x:Name="t_mk"/><PasswordBox x:Name="mk"/></StackPanel>
    <Button x:Name="tao" Margin="0,10,0,0" Padding="12,10" FontWeight="Bold"/>
   </StackPanel><ScrollViewer VerticalScrollBarVisibility="Auto"><StackPanel Margin="0,0,8,0">
    <DockPanel><Button x:Name="nen" DockPanel.Dock="Right" Content="&#x25D1;" VerticalAlignment="Center"/><Border Background="#2563EB" CornerRadius="10" Width="40" Height="40" HorizontalAlignment="Left" DockPanel.Dock="Left"><TextBlock Text="R" Foreground="White" FontSize="22" FontWeight="Bold" HorizontalAlignment="Center" Margin="0,4,0,0"/></Border><TextBlock Text="Rain VM" FontSize="26" FontWeight="Bold" Foreground="#3B82F6" Margin="10,2,0,0"/></DockPanel>
    <TextBlock x:Name="t_mau"/><ComboBox x:Name="mau"/>
    <TextBlock x:Name="t_ten"/><TextBox x:Name="ten"/>
    <TextBlock x:Name="t_app"/><StackPanel Orientation="Horizontal"><RadioButton x:Name="vmw" Content="VMware" IsChecked="True" GroupName="a"/><RadioButton x:Name="vbox" Content="VirtualBox" GroupName="a"/></StackPanel>
    <TextBlock x:Name="t_os"/><StackPanel Orientation="Horizontal"><RadioButton x:Name="win" Content="Windows 11" IsChecked="True" GroupName="o"/><RadioButton x:Name="lin" Content="Linux" GroupName="o"/><RadioButton x:Name="and" Content="Android" GroupName="o"/></StackPanel>
    <TextBlock Text="ISO"/><DockPanel><Button x:Name="bIso" Content="..." DockPanel.Dock="Right" Margin="6,0,0,0"/><TextBox x:Name="iso"/></DockPanel>
    <TextBlock x:Name="t_sha"/><DockPanel><Button x:Name="bSha" DockPanel.Dock="Right" Margin="6,0,0,0"/><TextBox x:Name="sha"/></DockPanel>
    <WrapPanel Margin="0,6,0,0"><Button x:Name="isoWin" Content="ISO Windows 11"/><Button x:Name="isoUbu" Content="ISO Ubuntu"/><Button x:Name="isoMint" Content="ISO Mint"/></WrapPanel>
    <TextBlock x:Name="t_dir"/><DockPanel><Button x:Name="bDir" Content="..." DockPanel.Dock="Right" Margin="6,0,0,0"/><TextBox x:Name="dir"/></DockPanel>
    <UniformGrid Columns="3">
     <StackPanel Margin="0,0,6,0"><TextBlock Text="CPU"/><TextBox x:Name="cpu" Text="2"/></StackPanel>
     <StackPanel Margin="0,0,6,0"><TextBlock Text="RAM (GB)"/><TextBox x:Name="ram" Text="4"/></StackPanel>
     <StackPanel><TextBlock x:Name="t_dl"/><TextBox x:Name="dl" Text="64"/></StackPanel>
    </UniformGrid>
   </StackPanel></ScrollViewer></DockPanel>
   <DockPanel Grid.Column="2">
    <TextBlock x:Name="t_ds" DockPanel.Dock="Top" FontSize="18"/>
    <WrapPanel DockPanel.Dock="Bottom" Margin="0,8,0,0"><Button x:Name="mo"/><Button x:Name="nhan"/><Button x:Name="snap"/><Button x:Name="lui"/><Button x:Name="xoa" Background="#B91C1C"/><Button x:Name="log"/></WrapPanel>
    <Grid><ListBox x:Name="ds" Background="Transparent" Foreground="{DynamicResource Chu}" BorderBrush="#60A5FA" HorizontalContentAlignment="Stretch" ScrollViewer.HorizontalScrollBarVisibility="Disabled">
     <ListBox.ItemTemplate><DataTemplate><Border Background="{DynamicResource The}" CornerRadius="10" Padding="10,4" Margin="2"><TextBlock Text="{Binding}" TextWrapping="Wrap"/></Border></DataTemplate></ListBox.ItemTemplate>
    </ListBox><TextBlock x:Name="trong" Opacity="0.65" HorizontalAlignment="Center" VerticalAlignment="Center" TextAlignment="Center"/></Grid>
   </DockPanel>
  </Grid>
 </DockPanel>
</Window>
'@
$w = [Windows.Markup.XamlReader]::Load((New-Object Xml.XmlNodeReader $x))
foreach ($n in 'chay','tt','than','t_ten','ten','t_app','vmw','vbox','t_os','win','lin','and','bIso','iso','t_dir','bDir','dir','cpu','ram','t_dl','dl','tao','t_ds','mo','snap','lui','xoa','log','ds','nen','t_mau','mau','t_sha','bSha','sha','isoWin','isoUbu','isoMint','tudong','khung','t_user','user','t_mk','mk','nhan','trong') { Set-Variable "c_$n" $w.FindName($n) }
$c_t_ten.Text = L 'Tên máy ảo' 'VM name'
$c_t_app.Text = L 'Phần mềm' 'VM app'
$c_t_os.Text = L 'Hệ điều hành' 'Operating system'
$c_t_dir.Text = L 'Thư mục lưu' 'Folder'
$c_t_dl.Text = L 'Ổ đĩa (GB)' 'Disk (GB)'
$c_t_ds.Text = L 'Máy ảo của bạn' 'Your VMs'
$c_tao.Content = L 'Tạo máy ảo' 'Create VM'
$c_mo.Content = L 'Mở' 'Open'
$c_snap.Content = L 'Lưu snapshot' 'Take snapshot'
$c_lui.Content = L 'Quay lại snapshot' 'Restore snapshot'
$c_xoa.Content = L 'Xóa' 'Delete'
$c_log.Content = L 'Xem log' 'View log'
$c_dir.Text = Join-Path ([Environment]::GetFolderPath('MyDocuments')) 'Virtual Machines'

function Bom { $w.Dispatcher.Invoke([Action]{}, 'Background') }
function Buoc($s) { $c_tt.Text = $s; Log $s; Bom }
# Chay lenh ngam, khong hien cua so, giao dien van phan hoi
function Chay($exe, [string[]]$ts) {
  $p = New-Object Diagnostics.Process
  $p.StartInfo.FileName = $exe
  $p.StartInfo.Arguments = ($ts | ForEach-Object { '"' + ($_ -replace '"','' -replace '(\\+)$','$1$1') + '"' }) -join ' '
  $p.StartInfo.UseShellExecute = $false; $p.StartInfo.CreateNoWindow = $true
  $p.StartInfo.RedirectStandardOutput = $true; $p.StartInfo.RedirectStandardError = $true
  Log "> $exe $($p.StartInfo.Arguments)"
  [void]$p.Start()
  $o = $p.StandardOutput.ReadToEndAsync(); $e = $p.StandardError.ReadToEndAsync()
  while (-not $p.HasExited) { Bom; Start-Sleep -Milliseconds 80 }
  $kq = $o.Result + $e.Result
  Log $kq
  if ($p.ExitCode -ne 0) { throw $kq }
  return $kq
}
function Tim($app) {
  if ($app -eq 'VirtualBox') { $f = 'VBoxManage.exe'; $ds = @($env:VBOX_MSI_INSTALL_PATH, "$env:ProgramW6432\Oracle\VirtualBox", "$env:ProgramFiles\Oracle\VirtualBox") }
  else {
    $f = 'vmware.exe'; $ds = @("${env:ProgramFiles(x86)}\VMware\VMware Workstation", "$env:ProgramFiles\VMware\VMware Workstation")
    $k = Get-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\VMware, Inc.\VMware Workstation' -ErrorAction SilentlyContinue
    if ($k) { $ds += $k.InstallPath }
  }
  foreach ($d in $ds) { if ($d -and (Test-Path (Join-Path $d $f))) { return $d.TrimEnd('\') } }
  if ($app -eq 'VirtualBox') { $u = 'https://www.virtualbox.org/wiki/Downloads' } else { $u = 'https://knowledge.broadcom.com/external/article/368667' }
  if (Hoi (L "Chưa cài $app. Mở trang tải?" "$app is not installed. Open the download page?")) { Start-Process $u }
  throw (L "Chưa cài $app." "$app is not installed.")
}
function Luu { [IO.File]::WriteAllText($kho, (ConvertTo-Json -InputObject @($script:may))) }
function Ve {
  $c_ds.Items.Clear()
  $c_trong.Text = L "Chưa có máy ảo nào.`nĐiền thông tin bên trái rồi bấm Tạo máy ảo." "No VMs yet.`nFill in the form, then click Create VM."
  if (@($script:may).Count) { $c_trong.Visibility = 'Collapsed' } else { $c_trong.Visibility = 'Visible' }
  $dangchay = ''
  $v = Join-Path "$env:ProgramFiles\Oracle\VirtualBox" 'VBoxManage.exe'
  if ($env:VBOX_MSI_INSTALL_PATH) { $v = Join-Path $env:VBOX_MSI_INSTALL_PATH 'VBoxManage.exe' }
  if (Test-Path $v) { try { $dangchay = (& $v list runningvms) -join "`n" } catch { Log $_ } }
  foreach ($m in $script:may) {
    $gb = 0
    if (Test-Path -LiteralPath $m.dir) { $gb = (Get-ChildItem -LiteralPath $m.dir -Recurse -File -ErrorAction SilentlyContinue | Measure-Object Length -Sum).Sum / 1GB }
    if ($m.app -eq 'VMware') { $bat = DangKhoa $m } else { $bat = $dangchay -match ('(?m)^"' + [regex]::Escape($m.name) + '"') }
    if ($bat) { $tt = L ([string][char]0x25CF + ' Đang chạy') ([string][char]0x25CF + ' Running') } else { $tt = L ([string][char]0x25CB + ' Đã tắt') ([string][char]0x25CB + ' Off') }
    [void]$c_ds.Items.Add(("{0}  -  {1}`n{2}  -  {3:N1} GB`n{4}" -f $m.name, $tt, $m.app, $gb, $m.dir))
  }
}
$script:may = @()
if (Test-Path $kho) {
  $j = Get-Content -LiteralPath $kho -Raw -Encoding UTF8 | ConvertFrom-Json
  $script:may = @($j | Where-Object { $_ })
} else {
  # Nhap may ao cu cua ban MayAo
  foreach ($f in Get-ChildItem $env:APPDATA -Filter 'TaoMayAo_*' -File) {
    if ((Get-Content -LiteralPath $f.FullName -Raw -Encoding UTF8) -match 'GOC=([^"\r\n]+)') {
      $ten = $f.BaseName.Substring(9); $d = Join-Path $Matches[1] $ten; $app = ($ten -split '_')[-1]
      if ((Test-Path -LiteralPath $d) -and -not ($script:may | Where-Object { $_.dir -eq $d })) { $script:may += [pscustomobject]@{ name = $ten; app = $app; os = ($ten -split '_')[0]; dir = $d } }
    }
  }
  Luu
}

function KiemTen {
  $ten = $c_ten.Text.Trim()
  if ($ten -notmatch '^[\w \-]{1,40}$') { throw (L 'Tên chỉ gồm chữ, số, dấu cách, - và _ (tối đa 40).' 'Name: letters, digits, spaces, - or _ (max 40).') }
  if ($script:may | Where-Object { $_.name -eq $ten }) { throw (L 'Tên này đã có.' 'That name is taken.') }
  return $ten
}
function TaoMay {
  $ten = KiemTen
  if ($c_tudong.IsChecked) {
    if (-not $c_vbox.IsChecked -or $c_and.IsChecked) { throw (L 'Cài tự động chỉ hỗ trợ VirtualBox với Windows hoặc Linux.' 'Auto install needs VirtualBox with Windows or Linux.') }
    if ($c_user.Text -cnotmatch '^[a-z][a-z0-9]{0,19}$' -or $c_mk.Password.Length -lt 4) { throw (L 'Tên đăng nhập: chữ thường và số. Mật khẩu từ 4 ký tự.' 'User: lowercase letters and digits. Password: 4+ characters.') }
  }
  $iso = $c_iso.Text.Trim('" ')
  if ($iso -notmatch '\.iso$' -or -not (Test-Path -LiteralPath $iso -PathType Leaf)) { throw (L 'Không thấy file ISO.' 'ISO file not found.') }
  $cpu = 0; $ram = 0; $dl = 0
  if (-not ([int]::TryParse($c_cpu.Text, [ref]$cpu) -and [int]::TryParse($c_ram.Text, [ref]$ram) -and [int]::TryParse($c_dl.Text, [ref]$dl))) { throw (L 'CPU, RAM, ổ đĩa phải là số.' 'CPU, RAM and disk must be numbers.') }
  $may_gb = [Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
  if ($cpu -lt 1 -or $cpu -gt [Environment]::ProcessorCount -or $ram -lt 2 -or $ram -ge $may_gb -or $dl -lt 8 -or $dl -gt 8000) { throw (L 'Cấu hình ngoài giới hạn của máy.' 'Settings are out of range for this PC.') }
  $isWin = [bool]$c_win.IsChecked
  if ($isWin -and ($cpu -lt 2 -or $ram -lt 4 -or $dl -lt 64)) { throw (L 'Windows 11 cần 2 CPU, 4 GB RAM, 64 GB.' 'Windows 11 needs 2 CPUs, 4 GB RAM, 64 GB.') }
  if (-not (Get-CimInstance Win32_ComputerSystem).HypervisorPresent -and -not @(Get-CimInstance Win32_Processor)[0].VirtualizationFirmwareEnabled) {
    if (-not (Hoi (L 'Ảo hóa có vẻ đang tắt trong BIOS. Vẫn tạo?' 'Virtualization seems disabled in BIOS. Create anyway?'))) { return }
  }
  $root = $c_dir.Text.Trim('" ')
  $trong = (New-Object IO.DriveInfo ([IO.Path]::GetPathRoot($root))).AvailableFreeSpace / 1GB
  if ($trong -lt 10) { throw (L 'Ổ đĩa còn dưới 10 GB.' 'Less than 10 GB free.') }
  if ($trong -lt $dl -and -not (Hoi (L "Ổ chỉ còn $([int]$trong) GB, máy ảo có thể lớn tới $dl GB. Vẫn tạo?" "Only $([int]$trong) GB free; the VM may grow to $dl GB. Continue?"))) { return }
  if ($c_vbox.IsChecked) { $app = 'VirtualBox' } else { $app = 'VMware' }
  $nha = Tim $app
  $d = Join-Path $root $ten
  if (Test-Path -LiteralPath $d) { throw (L "Thư mục đã tồn tại: $d" "Folder already exists: $d") }
  $mb = $ram * 1024
  if ($app -eq 'VirtualBox') {
    $vb = "$nha\VBoxManage.exe"
    if ((Chay $vb @('list','vms')) -match ('(?m)^"' + [regex]::Escape($ten) + '"')) { throw (L 'VirtualBox đã có máy tên này.' 'VirtualBox already has this name.') }
  }
  New-Item -ItemType Directory -Force $d | Out-Null
  $dangky = $false
  try {
    Buoc (L 'Đang tạo ổ đĩa và cấu hình...' 'Creating disk and configuration...')
    if ($app -eq 'VirtualBox') {
      if ($isWin) { $os = 'Windows11_64' } else { $os = 'Linux_64' }
      Chay $vb @('createvm','--name',$ten,'--ostype',$os,'--basefolder',$root,'--register') | Out-Null
      $dangky = $true
      Chay $vb @('modifyvm',$ten,'--cpus',"$cpu",'--memory',"$mb",'--chipset','ich9','--ioapic','on','--vram','128','--graphicscontroller','vmsvga','--nic1','nat','--mouse','usbtablet','--usb-xhci','on','--audio-enabled','on','--audio-out','on') | Out-Null
      if ($isWin) {
        Chay $vb @('modifyvm',$ten,'--firmware','efi','--tpm-type','2.0','--graphicscontroller','vboxsvga') | Out-Null
        foreach ($a in 'inituefivarstore','enrollmssignatures','enrollorclpk') { Chay $vb @('modifynvram',$ten,$a) | Out-Null }
        Chay $vb @('modifynvram',$ten,'secureboot','--enable') | Out-Null
      }
      Chay $vb @('createmedium','disk','--filename',"$d\disk.vdi",'--size',"$($dl * 1024)") | Out-Null
      Chay $vb @('storagectl',$ten,'--name','SATA','--add','sata','--controller','IntelAhci') | Out-Null
      Chay $vb @('storageattach',$ten,'--storagectl','SATA','--port','0','--device','0','--type','hdd','--medium',"$d\disk.vdi") | Out-Null
      Chay $vb @('storageattach',$ten,'--storagectl','SATA','--port','1','--device','0','--type','dvddrive','--medium',$iso) | Out-Null
    } else {
      Chay "$nha\vmware-vdiskmanager.exe" @('-c','-s',"${dl}GB",'-a','lsilogic','-t','1',"$d\disk.vmdk") | Out-Null
      if ($isWin) { $os = 'windows11-64' } else { $os = 'other5xlinux-64' }
      $v = [ordered]@{ '.encoding'='UTF-8'; 'config.version'='8'; 'virtualHW.version'='19'; 'displayName'=$ten; 'guestOS'=$os; 'memsize'="$mb"; 'numvcpus'="$cpu"; 'cpuid.coresPerSocket'="$cpu"; 'mks.enable3d'='TRUE'
        'pciBridge0.present'='TRUE'; 'pciBridge4.present'='TRUE'; 'pciBridge4.virtualDev'='pcieRootPort'; 'pciBridge4.functions'='8'
        'sata0.present'='TRUE'; 'sata0:0.present'='TRUE'; 'sata0:0.fileName'='disk.vmdk'; 'sata0:1.present'='TRUE'; 'sata0:1.deviceType'='cdrom-image'; 'sata0:1.fileName'=$iso
        'ethernet0.present'='TRUE'; 'ethernet0.connectionType'='nat'; 'ethernet0.virtualDev'='e1000e'; 'usb.present'='TRUE'; 'ehci.present'='TRUE'; 'sound.present'='TRUE'; 'sound.virtualDev'='hdaudio'; 'sound.autodetect'='TRUE' }
      if ($isWin) { $v['firmware'] = 'efi'; $v['uefi.secureBoot.enabled'] = 'TRUE' }
      [IO.File]::WriteAllLines("$d\$ten.vmx", [string[]]($v.Keys | ForEach-Object { '{0} = "{1}"' -f $_, $v[$_] }))
    }
  } catch {
    if ($dangky) { try { Chay $vb @('unregistervm',$ten,'--delete') | Out-Null } catch { Log $_ } }
    Remove-Item -LiteralPath $d -Recurse -Force -ErrorAction SilentlyContinue
    throw
  }
  if ($isWin) { $os = 'Windows' } else { $os = 'Other' }
  $script:may += [pscustomobject]@{ name = $ten; app = $app; os = $os; dir = $d }
  Luu
  if ($c_tudong.IsChecked) {
    Buoc (L 'Đang chuẩn bị cài tự động...' 'Preparing auto install...')
    $co = '--user-password-file='
    if ((Chay $vb @('--version')) -match '(\d+\.\d+)' -and [version]$Matches[1] -lt [version]'7.1') { $co = '--password-file=' }
    $tam = [IO.Path]::GetTempFileName()
    try {
      [IO.File]::WriteAllText($tam, $c_mk.Password)
      Chay $vb @('unattended','install',$ten,"--iso=$iso","--user=$($c_user.Text)","$co$tam",'--start-vm=gui') | Out-Null
    } finally { Remove-Item -LiteralPath $tam -Force; $c_mk.Clear() }
  }
  Buoc (L "Đã tạo $ten. Chọn trong danh sách rồi bấm Mở." "Created $ten. Select it and click Open.")
}
function Chon { if ($c_ds.SelectedIndex -lt 0) { throw (L 'Hãy chọn một máy trong danh sách.' 'Select a VM first.') }; $script:may[$c_ds.SelectedIndex] }
function Vmx($m) { Join-Path $m.dir "$($m.name).vmx" }
function DangKhoa($m) { Test-Path -LiteralPath "$(Vmx $m).lck" }
function MoMay {
  $m = Chon; $nha = Tim $m.app
  if ($m.app -eq 'VirtualBox') { Chay "$nha\VBoxManage.exe" @('startvm',$m.name,'--type','gui') | Out-Null; return }
  $f = Vmx $m
  if ($m.os -eq 'Windows' -and -not (Select-String -LiteralPath $f -Pattern 'vtpm.present' -Quiet)) {
    Bao (L 'Windows 11 cần TPM: VM Settings > Options > Access Control > Encrypt, rồi Hardware > Add > Trusted Platform Module. Sau đó bấm Power on.' 'Windows 11 needs TPM: VM Settings > Options > Access Control > Encrypt, then Hardware > Add > Trusted Platform Module. Then Power on.')
    Start-Process "$nha\vmware.exe" "`"$f`""
  } else { Start-Process "$nha\vmware.exe" "-x `"$f`"" }
}
function Snapshot($quayLai) {
  $m = Chon; $nha = Tim $m.app
  if ($quayLai -and -not (Hoi (L 'Mọi thay đổi sau snapshot sẽ mất. Tiếp tục?' 'Changes made after the snapshot will be lost. Continue?'))) { return }
  $ten = 'Rain-{0:yyyyMMdd-HHmmss}' -f (Get-Date)
  Buoc (L 'Đang xử lý snapshot...' 'Working on snapshot...')
  if ($m.app -eq 'VirtualBox') {
    if ($quayLai) { $ts = @('snapshot',$m.name,'restorecurrent') } else { $ts = @('snapshot',$m.name,'take',$ten) }
    Chay "$nha\VBoxManage.exe" $ts | Out-Null
  } else {
    $run = "$nha\vmrun.exe"; $f = Vmx $m
    if ($quayLai) {
      if (DangKhoa $m) { throw (L 'Hãy tắt máy ảo trước.' 'Power off the VM first.') }
      $cuoi = (Chay $run @('-T','ws','listSnapshots',$f)) -split '\r?\n' | Where-Object { $_ -like 'Rain-*' } | Sort-Object | Select-Object -Last 1
      if (-not $cuoi) { throw (L 'Chưa có snapshot.' 'No snapshot yet.') }
      Chay $run @('-T','ws','revertToSnapshot',$f,$cuoi) | Out-Null
    } else { Chay $run @('-T','ws','snapshot',$f,$ten) | Out-Null }
  }
  Buoc (L 'Xong.' 'Done.')
}
function XoaMay {
  $m = Chon
  if (-not (Hoi (L "Xóa vĩnh viễn '$($m.name)' và mọi dữ liệu trong:`n$($m.dir)" "Permanently delete '$($m.name)' and everything in:`n$($m.dir)"))) { return }
  $vbf = Join-Path $m.dir "$($m.name).vbox"
  if ($m.app -eq 'VMware') { if (DangKhoa $m) { throw (L 'Hãy tắt máy ảo trước.' 'Power off the VM first.') }; $that = Test-Path -LiteralPath (Vmx $m) }
  else {
    $that = Test-Path -LiteralPath $vbf
    $vb = "$(Tim 'VirtualBox')\VBoxManage.exe"
    if ((Chay $vb @('list','vms')) -match ('(?m)^"' + [regex]::Escape($m.name) + '"')) {
      if (-not $that) { throw (L 'Máy trùng tên trong VirtualBox nằm ở thư mục khác, không xóa.' 'The VirtualBox VM with this name is elsewhere; not deleting.') }
      Chay $vb @('unregistervm',$m.name,'--delete') | Out-Null
    }
  }
  # Chi xoa thu muc khi dung la thu muc cua may ao nay
  if ($that -and (Test-Path -LiteralPath $m.dir)) { Remove-Item -LiteralPath $m.dir -Recurse -Force }
  $script:may = @($script:may | Where-Object { $_.dir -ne $m.dir })
  Luu
  Buoc (L 'Đã gỡ khỏi danh sách.' 'Removed.')
}
function NhanBan {
  $m = Chon; $ten = KiemTen; $nha = Tim $m.app
  $root = $c_dir.Text.Trim('" '); $d = Join-Path $root $ten
  if (Test-Path -LiteralPath $d) { throw (L "Thư mục đã tồn tại: $d" "Folder already exists: $d") }
  Buoc (L 'Đang nhân bản, có thể mất vài phút...' 'Cloning, this can take minutes...')
  if ($m.app -eq 'VirtualBox') { Chay "$nha\VBoxManage.exe" @('clonevm',$m.name,'--name',$ten,'--basefolder',$root,'--register') | Out-Null }
  else {
    if (DangKhoa $m) { throw (L 'Hãy tắt máy ảo trước.' 'Power off the VM first.') }
    New-Item -ItemType Directory -Force $d | Out-Null
    Chay "$nha\vmrun.exe" @('-T','ws','clone',(Vmx $m),"$d\$ten.vmx",'full',"-cloneName=$ten") | Out-Null
  }
  $script:may += [pscustomobject]@{ name = $ten; app = $m.app; os = $m.os; dir = $d }
  Luu
  Buoc (L 'Đã nhân bản.' 'Cloned.')
}
function KiemSha {
  $can = $c_sha.Text.Trim()
  if ($can -notmatch '^[0-9a-fA-F]{64}$') { throw (L 'Dán mã SHA-256 (64 ký tự) từ trang tải chính thức.' 'Paste the 64-character SHA-256 from the official page.') }
  Buoc (L 'Đang tính SHA-256...' 'Hashing...')
  if ((Get-FileHash -LiteralPath $c_iso.Text.Trim('" ') -Algorithm SHA256).Hash -eq $can) { Bao (L 'File ISO khớp.' 'The ISO matches.') }
  else { Bao (L 'KHÔNG khớp. Đừng dùng file này, hãy tải lại.' 'Does NOT match. Do not use this file; download it again.') }
}
$c_t_mau.Text = L 'Mẫu cấu hình' 'Preset'
foreach ($t in (L 'Tùy chỉnh' 'Custom'), (L 'Học lập trình' 'Coding'), (L 'Test phần mềm' 'Software testing'), (L 'Máy yếu' 'Low-end PC')) { [void]$c_mau.Items.Add($t) }
$c_mau.SelectedIndex = 0
$c_mau.Add_SelectionChanged({
  if ($c_mau.SelectedIndex -eq 0) { return }
  $n = [Environment]::ProcessorCount; $g = [Math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory / 1GB)
  $cpu = 2; $ram = 4; $dl = 64
  if ($c_mau.SelectedIndex -eq 1) { $cpu = [Math]::Max(2, [Math]::Min(4, [int]($n / 2))); $ram = [Math]::Max(4, [Math]::Min(8, [int]($g / 2))); $dl = 80 }
  if ($c_mau.SelectedIndex -eq 3 -and -not $c_win.IsChecked) { $cpu = 1; $ram = 2; $dl = 32 }
  $c_cpu.Text = "$cpu"; $c_ram.Text = "$ram"; $c_dl.Text = "$dl"
})
$c_tudong.Content = L 'Cài hệ điều hành tự động (VirtualBox)' 'Automatic OS install (VirtualBox)'
$c_tudong.Add_Checked({ $c_khung.Visibility = 'Visible'; $c_vbox.IsChecked = $true })
$c_tudong.Add_Unchecked({ $c_khung.Visibility = 'Collapsed' })
$c_t_user.Text = L 'Tên đăng nhập' 'User name'
$c_t_mk.Text = L 'Mật khẩu' 'Password'
$c_t_sha.Text = L 'SHA-256 của ISO (không bắt buộc)' 'ISO SHA-256 (optional)'
$c_bSha.Content = L 'Kiểm tra' 'Verify'
$c_nhan.Content = L 'Nhân bản (dùng ô Tên)' 'Clone (uses Name box)'
$c_isoWin.Add_Click({ Start-Process 'https://www.microsoft.com/software-download/windows11' })
$c_isoUbu.Add_Click({ Start-Process 'https://ubuntu.com/download/desktop' })
$c_isoMint.Add_Click({ Start-Process 'https://linuxmint.com/download.php' })
$script:sang = $false
$c_nen.Add_Click({
  $script:sang = -not $script:sang
  if ($script:sang) { $mau = '#EFF6FF', '#0B1F4D', '#DBEAFE' } else { $mau = '#0B1F4D', '#FFFFFF', '#12306E' }
  $i = 0; foreach ($k in 'Nen','Chu','The') { $w.Resources[$k] = (New-Object Windows.Media.BrushConverter).ConvertFromString($mau[$i]); $i++ }
})
$c_nhan.Add_Click({ Lam { NhanBan } })
$c_bSha.Add_Click({ Lam { KiemSha } })
function Lam([scriptblock]$viec) {
  $c_than.IsEnabled = $false; $c_chay.Visibility = 'Visible'; $c_chay.IsIndeterminate = $true; $c_tt.Text = ''
  try { & $viec; Ve }
  catch { Log "LOI: $_"; $c_tt.Text = L 'Có lỗi, xem log.' 'Failed, see the log.'; Bao "$_" }
  finally { $c_than.IsEnabled = $true; $c_chay.IsIndeterminate = $false; $c_chay.Visibility = 'Hidden' }
}
$c_tao.Add_Click({ Lam { TaoMay } })
$c_mo.Add_Click({ Lam { MoMay } })
$c_snap.Add_Click({ Lam { Snapshot $false } })
$c_lui.Add_Click({ Lam { Snapshot $true } })
$c_xoa.Add_Click({ Lam { XoaMay } })
$c_log.Add_Click({ if (-not (Test-Path $nhatky)) { Log 'Rain VM' }; Start-Process notepad.exe "`"$nhatky`"" })
$c_bIso.Add_Click({ $d = New-Object Windows.Forms.OpenFileDialog; $d.Filter = 'ISO|*.iso'; if ($d.ShowDialog() -eq 'OK') { $c_iso.Text = $d.FileName } })
$c_bDir.Add_Click({ $d = New-Object Windows.Forms.FolderBrowserDialog; if ($d.ShowDialog() -eq 'OK') { $c_dir.Text = $d.SelectedPath } })
# Khong cho dong cua so khi dang tao may
$w.Add_Closing({ if (-not $c_than.IsEnabled) { $_.Cancel = $true } })
Ve
[void]$w.ShowDialog()
