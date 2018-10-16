From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cherrytree: 0.38.5 -> 0.38.6
Date: Tue, 16 Oct 2018 07:00:52 +0000
Message-ID: <48526.c430123734@nixpkgs.nixlore.dev>
In-Reply-To: <48526@nixpkgs.nixlore.dev>
References: <48526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48526#issuecomment-430123734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48526&attempt_id=0f2b7ff2-4958-4cd2-8fc1-156ec44108a7)

The following builds were skipped because they don't evaluate on x86_64-darwin: cherrytree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
