From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quakespasm, vkquake: enable userdirs support
Date: Sat, 14 Apr 2018 21:53:32 +0000
Message-ID: <38950.c381363155@nixpkgs.nixlore.dev>
In-Reply-To: <38950@nixpkgs.nixlore.dev>
References: <38950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38950#issuecomment-381363155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38950&attempt_id=9425cafd-47bd-4160-8cc4-4be750855979)

Attempted: vkquake

The following builds were skipped because they don't evaluate on x86_64-linux: quakespasm,

Partial log (click to expand)
```
Cannot nix-instantiate `quakespasm,' because:
error: attribute ‘quakespasm,’ in selection path ‘quakespasm,’ not found

/nix/store/q9i5c3i0a6bgbrz4ak5fbwyxl36j7pkh-vkquake-0.97.3
```
