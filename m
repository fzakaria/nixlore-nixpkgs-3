From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add versions to packages missing it
Date: Thu, 24 May 2018 08:51:40 +0000
Message-ID: <41009.c391639451@nixpkgs.nixlore.dev>
In-Reply-To: <41009@nixpkgs.nixlore.dev>
References: <41009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41009#issuecomment-391639451
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41009&attempt_id=ca3ef87b-b4ae-478f-a566-8cd289d6be74)

Attempted: okteta

The following builds were skipped because they don't evaluate on aarch64-linux: atlassian-cli, renoise, simgrid

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/xlzbdbska6j2kv4s6wpvms0qgd5z84sd-okteta-17.12.3.drv
waiting for locks or build slots...
/nix/store/maf8w4gddbcaq4qmx415x58ssf0s0h39-okteta-17.12.3
```
