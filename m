From: "MetalArend" <MetalArend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSH login delayed by 25 seconds with pam_systemd(sshd:session): Failed to create session: Connection timed out
Date: Thu, 21 Apr 2022 08:26:11 +0000
Message-ID: <30348.c1104863866@nixpkgs.nixlore.dev>
In-Reply-To: <30348@nixpkgs.nixlore.dev>
References: <30348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30348#issuecomment-1104863866
X-GitHub-Login: MetalArend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I keep restarting my laptop with NixOS a few times, because it starts up to a tty1 login screen, instead of a gui screen to login. The error happens with the gdm-launch-environment: 
```
Apr 21 10:18:39 nixos gdm-launch-environment][1035]: pam_systemd(gdm-launch-environment:session): Failed to create session: Connection timed out
Apr 21 10:18:39 nixos /nix/store/iwvnb7wzrjvqrz4k05hpjlhbrfqdqq72-gdm-40.0/libexec/gdm-wayland-session[1225]: Unable to run session message bus
```
