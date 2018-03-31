From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.0.3 -> 1.0.4
Date: Sat, 31 Mar 2018 14:29:39 +0000
Message-ID: <38226.c377696893@nixpkgs.nixlore.dev>
In-Reply-To: <38226@nixpkgs.nixlore.dev>
References: <38226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38226#issuecomment-377696893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38226&attempt_id=1436603a-10f1-41e8-a9fc-8e5eec5a4823)

The following builds were skipped because they don't evaluate on aarch64-linux: inboxer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```
