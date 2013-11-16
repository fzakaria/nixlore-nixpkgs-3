From: "kevinfish" <kevinfish@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: youtube viewer goes blank when switching tabs on chromium
Date: Sat, 16 Nov 2013 14:47:26 +0000
Message-ID: <1226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1226
X-GitHub-Login: kevinfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

start a youtube video, open a new tab, switch to it, do some other random thing, come back, the youtube player is just a black rectangle.  No controls, no video (although the sound will still be playing if you left it running).   The only way to recover I can see is to reload the page (the most annoying part of which is you have to watch all the ads over again).

Here's a sample of the console output:

ailed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
[8780:8780:1116/012641:ERROR:gtk_plugin_container_manager.cc(132)] Request for widget host for unknown window id 40083283
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
[8780:8790:1116/021142:ERROR:audio_manager_base.cc(422)] Not implemented reached in virtual std::string media::AudioManagerBase::GetDefaultOutputDeviceID()
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory
Failed to open VDPAU backend libvdpau_nvidia.so: cannot open shared object file: No such file or directory

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1226
