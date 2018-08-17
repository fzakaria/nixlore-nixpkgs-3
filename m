From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnome3.gdm: fix CVE-2018-14424
Date: Fri, 17 Aug 2018 07:50:51 +0000
Message-ID: <45208.c413787138@nixpkgs.nixlore.dev>
In-Reply-To: <45208@nixpkgs.nixlore.dev>
References: <45208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45208#issuecomment-413787138
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45208&attempt_id=77324b0a-ac95-43eb-8d9f-93979c357914)

Attempted: gnome3.gdm

Partial log (click to expand)
```
strip is /nix/store/hy39vplmzpwckvzxgyhr54dwz0mnfv2p-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/lib  /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/libexec  /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/bin  /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/sbin
patching script interpreter paths in /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1
/nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/etc/gdm/PostSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/etc/gdm/PreSession/Default: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/etc/gdm/PostLogin/Default.sample: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/etc/gdm/Init/Default: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1...
moving /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/sbin/* to /nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1/bin
/nix/store/77q764p2qsgbkklrywxfly3xrd56s695-gdm-3.26.2.1
```
