From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librealsense: 2.14.1 -> 2.15.0
Date: Fri, 17 Aug 2018 07:18:37 +0000
Message-ID: <45204.c413779908@nixpkgs.nixlore.dev>
In-Reply-To: <45204@nixpkgs.nixlore.dev>
References: <45204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45204#issuecomment-413779908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45204&attempt_id=ea4d90e9-bfee-4901-b803-d681b380fd5b)

The following builds were skipped because they don't evaluate on aarch64-linux: librealsense

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
