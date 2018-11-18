From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remmina: 1.2.32 -> 1.2.32.1
Date: Sun, 18 Nov 2018 12:46:48 +0000
Message-ID: <50571.c439690279@nixpkgs.nixlore.dev>
In-Reply-To: <50571@nixpkgs.nixlore.dev>
References: <50571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50571#issuecomment-439690279
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50571&attempt_id=c6ec729a-e1d5-4418-875b-9777bb50cd9a)

Attempted: remmina

Partial log (click to expand)
```
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/bin/.remmina-gnome-wrapped: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/bin/.gnome-session-remmina-wrapped: interpreter directive changed from " /bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/remmina_traceroute.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
/nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/vg9477j4nafj505cr9agvgndxys7743x-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/4hr91vhyzqdn20xlvc23f4vr3gvswcyl-remmina-1.2.32.1...
```
