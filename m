From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqldeveloper: 17.4.0.355.2349 -> 17.4.1.054.0712
Date: Mon, 19 Mar 2018 01:44:14 +0000
Message-ID: <37346.c374078125@nixpkgs.nixlore.dev>
In-Reply-To: <37346@nixpkgs.nixlore.dev>
References: <37346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37346#issuecomment-374078125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37346&attempt_id=74bc26b9-b953-4a7a-971a-4ca49dc0727f)

The following builds were skipped because they don't evaluate on x86_64-linux: sqldeveloper

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```
