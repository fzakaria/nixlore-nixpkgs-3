From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Sun, 29 Mar 2020 08:13:40 +0000
Message-ID: <83419.c605601639@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-605601639
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like nixpkgs-review is not a package in nix... so I ran `nix-review pr 83419`
Here are the results:
```
2 package failed to build:
rippled rippled-validator-keys-tool

3 package built:
boost172 qmediathekview zcash

```
