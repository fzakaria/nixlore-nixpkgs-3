From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] protobuf: default to 3.6
Date: Tue, 25 Sep 2018 18:01:30 +0000
Message-ID: <47353.c424442819@nixpkgs.nixlore.dev>
In-Reply-To: <47353@nixpkgs.nixlore.dev>
References: <47353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47353#issuecomment-424442819
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47353&attempt_id=be63f82a-0bd4-45e3-81fa-815fcff53a59)

Attempted: protobuf

The following builds were skipped because they don't evaluate on x86_64-darwin: pokerth

Partial log (click to expand)
```
a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/0a17pqjvqd4ys4rc9ifrndzqp8wnff7w-protobuf-3.6.1
```
