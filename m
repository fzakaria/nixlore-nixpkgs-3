From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Sat, 05 May 2018 00:16:42 +0000
Message-ID: <39938.c386764661@nixpkgs.nixlore.dev>
In-Reply-To: <39938@nixpkgs.nixlore.dev>
References: <39938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39938#issuecomment-386764661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39938&attempt_id=90dff16c-2d6e-4187-9b76-a62411a095cd)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.switch-test

Partial log (click to expand)
```
Cannot nix-instantiate `tests.switch-test' because:
[31;1merror:[0m attribute 'switch-test' in selection path 'tests.switch-test' not found

```
