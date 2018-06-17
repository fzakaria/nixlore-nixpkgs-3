From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rpcs3: 0.0.4-8032 -> 0.0.5-6980
Date: Sun, 17 Jun 2018 19:10:52 +0000
Message-ID: <41414.c397899747@nixpkgs.nixlore.dev>
In-Reply-To: <41414@nixpkgs.nixlore.dev>
References: <41414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-397899747
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41414&attempt_id=bf5ad18e-25f6-4eac-9a1f-7622dad5e329)

Attempted: rpcs3

Partial log (click to expand)
```
Deleted remote-tracking branch origin/release_39 (was a093ef43dd5).
Deleted remote-tracking branch origin/release_40 (was c8fccc53ed6).
Deleted remote-tracking branch origin/release_50 (was 1368f4044e6).
Deleted remote-tracking branch origin/release_60 (was e9b8c0e3cd6).
Deleted remote-tracking branch origin/stable (was 2dfb4034816).
Deleted remote-tracking branch origin/testing (was d5c2cca7246).
Deleted tag 'continuous-linux-release_60' (was e9b8c0e3cd6)
fixed-output derivation produced path '/nix/store/23zq8m0ald7g6rj95a909xpq5ybl7qrf-rpcs3-4db0cf0' with sha256 hash '0bjlrm2ka6njydvf0yk6n10hphbrqy1kr0syy0y388qj923n8lsb' instead of the expected hash '1hcafhlz6y1hkbfklszf4hbdiciwgswkwwdpw9j3kvyvgs2bwhfl'
cannot build derivation '/nix/store/2jj6hk46akfnbycmdhinf2p9w7l9rx51-rpcs3-0.0.5-6938.drv': 1 dependencies couldn't be built
error: build of '/nix/store/2jj6hk46akfnbycmdhinf2p9w7l9rx51-rpcs3-0.0.5-6938.drv' failed
```
