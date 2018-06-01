From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.Git: init at 0.42
Date: Fri, 01 Jun 2018 09:57:54 +0000
Message-ID: <41349.c393833849@nixpkgs.nixlore.dev>
In-Reply-To: <41349@nixpkgs.nixlore.dev>
References: <41349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41349#issuecomment-393833849
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41349&attempt_id=ab836bb5-b7bb-41f2-8c94-dce47176bb5e)

Attempted: perlPackages.Git

Partial log (click to expand)
```
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/gmd9jm491sqjg9jwkfdznh361g2fm9c7-perl-Git-0.42/lib
patching script interpreter paths in /nix/store/gmd9jm491sqjg9jwkfdznh361g2fm9c7-perl-Git-0.42
checking for references to /build in /nix/store/gmd9jm491sqjg9jwkfdznh361g2fm9c7-perl-Git-0.42...
shrinking RPATHs of ELF executables and libraries in /nix/store/lccx8w3z4kidr3pqh1msxlyk5gbirxlf-perl-Git-0.42-devdoc
gzipping man pages under /nix/store/lccx8w3z4kidr3pqh1msxlyk5gbirxlf-perl-Git-0.42-devdoc/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lccx8w3z4kidr3pqh1msxlyk5gbirxlf-perl-Git-0.42-devdoc
checking for references to /build in /nix/store/lccx8w3z4kidr3pqh1msxlyk5gbirxlf-perl-Git-0.42-devdoc...
/nix/store/gmd9jm491sqjg9jwkfdznh361g2fm9c7-perl-Git-0.42
```
