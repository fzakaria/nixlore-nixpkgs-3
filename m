From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] macOS closure-size reduction
Date: Thu, 03 May 2018 23:16:19 +0000
Message-ID: <39940.c386464666@nixpkgs.nixlore.dev>
In-Reply-To: <39940@nixpkgs.nixlore.dev>
References: <39940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39940#issuecomment-386464666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39940&attempt_id=f4d4c095-c57a-4210-9a8d-6ea0ac2be75d)

Attempted: gettext, stdenv

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.ICU

Partial log (click to expand)
```
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/z5pdzwf6s1cj8vfqsrb112n2ccrkih45-gettext-0.19.8
/nix/store/hx7dnwzz7m3llssvnkvjl3nidly30pwd-stdenv-linux
```
