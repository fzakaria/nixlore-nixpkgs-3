From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sssd: 1.16.1 -> 1.16.2
Date: Thu, 14 Jun 2018 05:00:05 +0000
Message-ID: <41963.c397170905@nixpkgs.nixlore.dev>
In-Reply-To: <41963@nixpkgs.nixlore.dev>
References: <41963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41963#issuecomment-397170905
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41963&attempt_id=cf0da8e9-d84b-4e06-9c29-96b0a8b26ecb)

Attempted: sssd

Partial log (click to expand)
```
shrinking /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/sbin/sss_groupmod
gzipping man pages under /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/lib  /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/libexec  /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/bin  /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/sbin
patching script interpreter paths in /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2
/nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/sbin/sss_debuglevel: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
/nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/sbin/sss_obfuscate: interpreter directive changed from "/usr/bin/python" to "/nix/store/6zmk1ankwbnydn447vnv8m3rqx8yjm6l-python-2.7.15/bin/python"
checking for references to /build in /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2...
moving /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/sbin/* to /nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2/bin
/nix/store/i0srimsn8chzyqblbf6jvzxndw0w35lg-sssd-1.16.2
```
