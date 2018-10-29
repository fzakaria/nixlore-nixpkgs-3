From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] HybridReverb2: init at 2.1.1
Date: Mon, 29 Oct 2018 23:50:57 +0000
Message-ID: <49080.c434122263@nixpkgs.nixlore.dev>
In-Reply-To: <49080@nixpkgs.nixlore.dev>
References: <49080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49080#issuecomment-434122263
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49080&attempt_id=e8b52407-da66-4587-b9a5-fe8339aecf3c)

Attempted: hybridreverb2

Partial log (click to expand)
```

trying https://github.com/jpcima/HybridReverb2-impulse-response-database/archive/v1.0.0.zip
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   151    0   151    0     0    275      0 --:--:-- --:--:-- --:--:--   275
100 25.3M    0 25.3M    0     0  11.3M      0 --:--:--  0:00:02 --:--:-- 18.7M
unpacking source archive /build/v1.0.0.zip
fixed-output derivation produced path '/nix/store/jq3imbfd825izhwc91394k24fs93js1l-source' with sha256 hash '1hlfxbbkahm1k2sk3c3n2mjaz7k80ky3r55xil8nfbvbv0qan89z' instead of the expected hash '1dha2kra50i86wvwbx7k1wgr2ws742583y1cnk2p8h58cdi4ynsl'
cannot build derivation '/nix/store/0vja2xm6sg7fvllg5sc2p76adnqfg7j9-HybridReverb2-2.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0vja2xm6sg7fvllg5sc2p76adnqfg7j9-HybridReverb2-2.1.1.drv' failed
```
