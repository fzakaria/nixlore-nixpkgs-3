From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration: use Net::DBus to retrieve the list of units
Date: Sat, 05 May 2018 00:16:44 +0000
Message-ID: <39938.c386764665@nixpkgs.nixlore.dev>
In-Reply-To: <39938@nixpkgs.nixlore.dev>
References: <39938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39938#issuecomment-386764665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39938&attempt_id=7ac32261-03cd-422b-9dc6-7b450d3273ba)

The following builds were skipped because they don't evaluate on x86_64-linux: tests.switch-test

Partial log (click to expand)
```
Cannot nix-instantiate `tests.switch-test' because:
error: attribute 'switch-test' in selection path 'tests.switch-test' not found

```
