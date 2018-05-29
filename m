From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.3 -> 0.22.1
Date: Tue, 29 May 2018 19:38:27 +0000
Message-ID: <41107.c392915933@nixpkgs.nixlore.dev>
In-Reply-To: <41107@nixpkgs.nixlore.dev>
References: <41107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41107#issuecomment-392915933
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41107&attempt_id=3d1c7f49-0d1c-4cd0-a014-08b00d331a63)

The following builds were skipped because they don't evaluate on aarch64-linux: pony-stable, pony

Partial log (click to expand)
```
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


Cannot nix-instantiate `pony' because:
[31;1merror:[0m attribute 'pony' in selection path 'pony' not found

```
