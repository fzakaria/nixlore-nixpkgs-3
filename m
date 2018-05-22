From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-xmpp-http-upload: init at 178096c
Date: Tue, 22 May 2018 07:00:35 +0000
Message-ID: <40908.c390883969@nixpkgs.nixlore.dev>
In-Reply-To: <40908@nixpkgs.nixlore.dev>
References: <40908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40908#issuecomment-390883969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40908&attempt_id=ad2d0ade-66ef-4e8c-ac2e-946c74e0a6bd)

The following builds were skipped because they don't evaluate on x86_64-darwin: purple-xmpp-http-upload

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```
