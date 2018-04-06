From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 14:22:24 +0000
Message-ID: <38483.c379268731@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379268731
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=8cca8305-27c6-43d2-a447-6ee87affb3c2)

Attempted: beancount, home-assistant, mitmproxy, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/927lil17z0h12lvbziw4dsrin3rllxna-python3.6-beancount-2.0.0
/nix/store/gnh4386ljgxgqm1ygcfk5dwrgdb0b0b4-homeassistant-0.65.5
/nix/store/6n9zlh1rdhsmmh4jv5zvpnl5qir8d451-python3.6-mitmproxy-3.0.4
/nix/store/1x069g63p15s0mi8av2d0zqpj6hgdssx-python-2.7.14
```
