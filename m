From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] masterpdfeditor: 4.3.82 -> 4.3.89
Date: Fri, 13 Apr 2018 17:03:31 +0000
Message-ID: <38910.c381199673@nixpkgs.nixlore.dev>
In-Reply-To: <38910@nixpkgs.nixlore.dev>
References: <38910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38910#issuecomment-381199673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38910&attempt_id=bf698996-247a-4af8-9479-8bda4335db3a)

The following builds were skipped because they don't evaluate on aarch64-linux: masterpdfeditor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
