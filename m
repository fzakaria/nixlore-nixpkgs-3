From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hashcat: 4.1.0 -> 4.2.1
Date: Wed, 08 Aug 2018 23:29:15 +0000
Message-ID: <44775.c411586411@nixpkgs.nixlore.dev>
In-Reply-To: <44775@nixpkgs.nixlore.dev>
References: <44775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44775#issuecomment-411586411
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44775&attempt_id=9f788e19-d8d7-4ff4-929e-436152a6e9cb)

Attempted: hashcat

Partial log (click to expand)
```
install -m 755 hashcat                                   /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1/bin/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1
shrinking /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1/bin/hashcat
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1/bin
patching script interpreter paths in /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1
/nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1/share/doc/hashcat/extra/tab_completion/install: interpreter directive changed from "/bin/bash" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1...
/nix/store/5m8i4gq1nsdjn22r3wisxsz57ydgpcdx-hashcat-4.2.1
```
