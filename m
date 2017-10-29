From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chez: 9.4 -> 9.5
Date: Sun, 29 Oct 2017 07:23:44 +0000
Message-ID: <30914.r72689437@nixpkgs.nixlore.dev>
In-Reply-To: <30914@nixpkgs.nixlore.dev>
References: <30914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30914#pullrequestreview-72689437
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012
shrinking /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/bin/scheme-script
shrinking /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/bin/scheme
shrinking /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/bin/petite
gzipping man pages under /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/share/man/
stripping (with flags -S) in /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/lib  /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012/bin
patching script interpreter paths in /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012
checking for references to /tmp/nix-build-chez-scheme-9.5-20171012.drv-0 in /nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012...
/nix/store/achbvjgikvrd5h4h8c3n1sdd1j9v1jc1-chez-scheme-9.5-20171012
```

Reviewed-by: GrahamcOfBorg <GrahamcOfBorg@users.noreply.github.com>
