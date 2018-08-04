From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simp_le: use python3Packages
Date: Sat, 04 Aug 2018 22:05:59 +0000
Message-ID: <44476.c410480882@nixpkgs.nixlore.dev>
In-Reply-To: <44476@nixpkgs.nixlore.dev>
References: <44476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44476#issuecomment-410480882
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc Seems like one of the builders is outdated:

> assertion failed at /var/lib/gc-of-borg/.nix-test-rs/repo/38dca4e3aa6bca43ea96d2fcc04e8229/builder/rbvermaa-spot/pkgs/build-support/closure-info.nix:11:1

This line contains
```nix
assert builtins.langVersion >= 5;
```

@GrahamcOfBorg test acme
