From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-hardkernel: 4.14.55-146 -> 4.14.66-147
Date: Tue, 28 Aug 2018 04:39:16 +0000
Message-ID: <45689.c416449017@nixpkgs.nixlore.dev>
In-Reply-To: <45689@nixpkgs.nixlore.dev>
References: <45689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45689#issuecomment-416449017
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45689&attempt_id=110e63bf-e601-4b03-b03b-5e716977f60c)

The following builds were skipped because they don't evaluate on x86_64-linux: linux_hardkernel_4_14

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
