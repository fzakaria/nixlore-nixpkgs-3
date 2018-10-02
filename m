From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.idea-community: add IntelliJ keyword to the longDescription
Date: Tue, 02 Oct 2018 07:01:09 +0000
Message-ID: <47650.c426169680@nixpkgs.nixlore.dev>
In-Reply-To: <47650@nixpkgs.nixlore.dev>
References: <47650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47650#issuecomment-426169680
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47650&attempt_id=a777a046-6895-457e-a539-268ec5b5fcc3)

The following builds were skipped because they don't evaluate on aarch64-linux: jetbrains.idea-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
