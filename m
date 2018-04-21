From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zipkin-server: init at 1.28.1
Date: Sat, 21 Apr 2018 20:19:47 +0000
Message-ID: <27257.c383326898@nixpkgs.nixlore.dev>
In-Reply-To: <27257@nixpkgs.nixlore.dev>
References: <27257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27257#issuecomment-383326898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.27257&attempt_id=1157f728-bedb-4a22-a636-a5844be1c116)

The following builds were skipped because they don't evaluate on aarch64-linux: zipkin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
