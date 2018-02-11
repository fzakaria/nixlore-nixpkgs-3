From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-wmiplus: init at 1.64
Date: Sun, 11 Feb 2018 17:34:32 +0000
Message-ID: <34250.c364770179@nixpkgs.nixlore.dev>
In-Reply-To: <34250@nixpkgs.nixlore.dev>
References: <34250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34250#issuecomment-364770179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34250&attempt_id=ffc3ad5a-54cc-4fa7-acae-450b008ee37e)

Partial log (click to expand)
```
configuring
no configure script, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mfb1ffs8yg93sf7h2asg6laxskjhgrcw-sensu-check-wmiplus-1.63
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mfb1ffs8yg93sf7h2asg6laxskjhgrcw-sensu-check-wmiplus-1.63/bin
patching script interpreter paths in /nix/store/mfb1ffs8yg93sf7h2asg6laxskjhgrcw-sensu-check-wmiplus-1.63
checking for references to /build in /nix/store/mfb1ffs8yg93sf7h2asg6laxskjhgrcw-sensu-check-wmiplus-1.63...
/nix/store/mfb1ffs8yg93sf7h2asg6laxskjhgrcw-sensu-check-wmiplus-1.63
```
