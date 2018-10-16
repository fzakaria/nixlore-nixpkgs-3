From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flatpak-builder: 1.0.0 -> 1.0.1
Date: Tue, 16 Oct 2018 05:35:19 +0000
Message-ID: <48514.c430106810@nixpkgs.nixlore.dev>
In-Reply-To: <48514@nixpkgs.nixlore.dev>
References: <48514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48514#issuecomment-430106810
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48514&attempt_id=2549e136-e542-4797-a06e-722970e6385b)

Attempted: flatpak-builder

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/cpdrn730k4r3psb7d9jqmvfhlxn94qpa-flatpak-builder-1.0.1-doc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/cpdrn730k4r3psb7d9jqmvfhlxn94qpa-flatpak-builder-1.0.1-doc
checking for references to /build in /nix/store/cpdrn730k4r3psb7d9jqmvfhlxn94qpa-flatpak-builder-1.0.1-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/p399iwp1bq4qhjknp9dj7rm3686i6y00-flatpak-builder-1.0.1-man
gzipping man pages under /nix/store/p399iwp1bq4qhjknp9dj7rm3686i6y00-flatpak-builder-1.0.1-man/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/p399iwp1bq4qhjknp9dj7rm3686i6y00-flatpak-builder-1.0.1-man
checking for references to /build in /nix/store/p399iwp1bq4qhjknp9dj7rm3686i6y00-flatpak-builder-1.0.1-man...
/nix/store/gwxjzsh9053sygdpmhwqaky2y52y03v5-flatpak-builder-1.0.1
```
