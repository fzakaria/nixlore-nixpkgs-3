From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-studio: 21.1.1 -> 21.1.2
Date: Thu, 17 May 2018 12:38:26 +0000
Message-ID: <40660.c389851711@nixpkgs.nixlore.dev>
In-Reply-To: <40660@nixpkgs.nixlore.dev>
References: <40660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40660#issuecomment-389851711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40660&attempt_id=79c26ec4-084c-45a3-9961-29c78005b430)

Attempted: obs-studio

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/i1avy2sglw494la3fzrvbbsp50w8xp6a-samba-4.7.6-dev
checking for references to /build in /nix/store/i1avy2sglw494la3fzrvbbsp50w8xp6a-samba-4.7.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/61r2i4h31aaw5kg6xlxhlzzgw9qibfn4-samba-4.7.6-man
gzipping man pages under /nix/store/61r2i4h31aaw5kg6xlxhlzzgw9qibfn4-samba-4.7.6-man/share/man/
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/61r2i4h31aaw5kg6xlxhlzzgw9qibfn4-samba-4.7.6-man
checking for references to /build in /nix/store/61r2i4h31aaw5kg6xlxhlzzgw9qibfn4-samba-4.7.6-man...
cannot build derivation '/nix/store/xrlipqmhbl8r2wp9sw3l3px8mf9i42qm-vlc-2.2.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/6ilnrgp7jm9y93v59nl8dw7d8gbsq3gr-obs-studio-21.1.2.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/6ilnrgp7jm9y93v59nl8dw7d8gbsq3gr-obs-studio-21.1.2.drv' failed
```
