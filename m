From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remmina: 1.2.0-rcgit.24 -> 1.2.30.1
Date: Sun, 17 Jun 2018 13:59:33 +0000
Message-ID: <42106.c397880880@nixpkgs.nixlore.dev>
In-Reply-To: <42106@nixpkgs.nixlore.dev>
References: <42106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42106#issuecomment-397880880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42106&attempt_id=a42ade57-6bd2-4d10-85f9-c8691d5ec820)

Attempted: remmina

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/launcher.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/functions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/remmina_filezilla_sftp.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/remmina_filezilla_sftp_pki.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/remmina_nslookup.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/remmina_ping.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
/nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/share/remmina/external_tools/remmina_traceroute.sh: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1...
Wrapping program /nix/store/yp7z6sq12dfzk7l39hvfcwjkgf37gmjk-remmina-1.2.30.1/bin/remmina
```
