From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] NetworkManager updatescripts
Date: Wed, 07 Mar 2018 06:01:55 +0000
Message-ID: <36404.c371032558@nixpkgs.nixlore.dev>
In-Reply-To: <36404@nixpkgs.nixlore.dev>
References: <36404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36404#issuecomment-371032558
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36404&attempt_id=950862a8-070f-4a33-9685-26da2ab0eb60)

Partial log (click to expand)
```
shrinking /nix/store/65da582p9jgakvwzbfysr785vnb0jfjv-NetworkManager-vpnc-gnome-1.2.4/lib/NetworkManager/libnm-vpn-plugin-vpnc.so
shrinking /nix/store/yyiwmqrwppr98gmylcqbhy2y3wg9d5rs-NetworkManager-openvpn-gnome-1.8.0/lib/NetworkManager/libnm-vpn-plugin-openvpn-editor.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/65da582p9jgakvwzbfysr785vnb0jfjv-NetworkManager-vpnc-gnome-1.2.4/lib  /nix/store/65da582p9jgakvwzbfysr785vnb0jfjv-NetworkManager-vpnc-gnome-1.2.4/libexec 
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yyiwmqrwppr98gmylcqbhy2y3wg9d5rs-NetworkManager-openvpn-gnome-1.8.0/lib  /nix/store/yyiwmqrwppr98gmylcqbhy2y3wg9d5rs-NetworkManager-openvpn-gnome-1.8.0/libexec 
patching script interpreter paths in /nix/store/65da582p9jgakvwzbfysr785vnb0jfjv-NetworkManager-vpnc-gnome-1.2.4
patching script interpreter paths in /nix/store/yyiwmqrwppr98gmylcqbhy2y3wg9d5rs-NetworkManager-openvpn-gnome-1.8.0
checking for references to /tmp/nix-build-NetworkManager-vpnc-gnome-1.2.4.drv-0 in /nix/store/65da582p9jgakvwzbfysr785vnb0jfjv-NetworkManager-vpnc-gnome-1.2.4...
checking for references to /tmp/nix-build-NetworkManager-openvpn-gnome-1.8.0.drv-0 in /nix/store/yyiwmqrwppr98gmylcqbhy2y3wg9d5rs-NetworkManager-openvpn-gnome-1.8.0...
```
