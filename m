From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: 1.7.3 -> 1.7.4
Date: Thu, 25 Oct 2018 13:59:43 +0000
Message-ID: <49103.c433062323@nixpkgs.nixlore.dev>
In-Reply-To: <49103@nixpkgs.nixlore.dev>
References: <49103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49103#issuecomment-433062323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49103&attempt_id=cb9fbaec-82ec-4722-acc5-672461343727)

Attempted: elixir

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-elixir-1.7.4.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/lib  /nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/bin
patching script interpreter paths in /nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4
/nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/lib/elixir/bin/elixir: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/lib/elixir/bin/elixirc: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4/lib/elixir/bin/iex: interpreter directive changed from "/bin/sh" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/sh"
/nix/store/vjh41qm53nb8li9lxl5j0hcm4w09690j-elixir-1.7.4
```
