From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 22:09:38 +0000
Message-ID: <48125.c428370361@nixpkgs.nixlore.dev>
In-Reply-To: <48125@nixpkgs.nixlore.dev>
References: <48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48125#issuecomment-428370361
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48125&attempt_id=11f102d9-04f9-448b-966c-1c98986b89a9)

Attempted: net_snmp, nixos-container, tinc, vdirsyncer

The following builds were skipped because they don't evaluate on aarch64-linux: sbt

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


/nix/store/gzvpmg53pc4flzbf0dkfwa5s7lb9xgl9-net-snmp-5.7.3
/nix/store/db9jg788mw9z111vvkcza9b6nvj5ph2n-nixos-container
/nix/store/grqc6jyg2zvvmhrqqb32xmcb69ybp5yk-tinc-1.0.35
/nix/store/dfabh0w3lkxfzpshj7c12aj25xlp9v72-vdirsyncer-0.17.0a3
```
