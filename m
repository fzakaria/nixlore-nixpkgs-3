From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg22: 2.2.9 -> 2.2.10
Date: Thu, 30 Aug 2018 21:49:57 +0000
Message-ID: <45809.c417478380@nixpkgs.nixlore.dev>
In-Reply-To: <45809@nixpkgs.nixlore.dev>
References: <45809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45809#issuecomment-417478380
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45809&attempt_id=d4ff8400-1cd1-41f5-9399-92eda7fad55d)

Attempted: gnupg22

Partial log (click to expand)
```
shrinking /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/libexec/gpg-protect-tool
shrinking /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/libexec/scdaemon
gzipping man pages under /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/lib  /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/libexec  /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/bin  /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/sbin
patching script interpreter paths in /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10
/nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10...
moving /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/sbin/* to /nix/store/k8hszhw063dsn9fjxxyqbb739c6cxyd2-gnupg-2.2.10/bin
```
