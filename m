From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navidromePlugins.listenbrainz-sync: init at 1.0.1
Date: Wed, 16 Dec 2026 23:04:07 +0000
Message-ID: <603119.c7788663669@nixpkgs.nixlore.dev>
In-Reply-To: <603119@nixpkgs.nixlore.dev>
References: <603119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603119#issuecomment-7788663669
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uhhh huh 🤔 
```
--------- Impacted packages on 'x86_64-linux' ---------
$ nix-eval-jobs --workers 13 --max-memory-size 2048 --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/tebriel/.cache/nixpkgs-review/pr-603119-2/nixpkgs nixpkgs-overlays=/tmp/tmp9um5n4pv' --no-allow-import-from-derivation --expr '(import /nix/store/zmx045j5sg52v0pjdcgnv72ppfd8fixh-nixpkgs-review-4.0.0/lib/python3.14/site-packages/nixpkgs_review/nix/evalAttrs.nix { attr-json = /tmp/tmp2l7uwpcx; include-tests = false; })' --apply 'd: { inherit (d) exists broken; }'
$ nom build --extra-experimental-features nix-command --option lint-url-literals fatal --nix-path 'nixpkgs=/home/tebriel/.cache/nixpkgs-review/pr-603119-2/nixpkgs nixpkgs-overlays=/tmp/tmp9um5n4pv' --no-allow-import-from-derivation --no-link --keep-going --stdin --option build-use-sandbox relaxed
these 6 derivations will be built:
  /nix/store/sb93l0m2dkch8wv7x1k529qvpi9mr7fj-source.drv
  /nix/store/y3xpcgnpmkwfgscrn0icpq2ii1yf1w04-listenbrainz-sync-1.0.1-vendor-staging.drv
  /nix/store/afmmdr560g85fgmrld9bxpp0l14dx73f-listenbrainz-sync-1.0.1-vendor.drv
  /nix/store/ym41lfdhyy9qb5s6ffr8gb5j7dzln8d6-listenbrainz-sync-1.0.1-vendor.drv
  /nix/store/x27szc63v5rhxlw8sppib53snkm1xqqc-listenbrainz-sync-1.0.1.drv
  /nix/store/q4yd040fzhrwrm6g2xk98ky6d9c31xxp-listenbrainz-sync-static-wasm32-unknown-wasip1-1.0.1.drv
source> building '/nix/store/sb93l0m2dkch8wv7x1k529qvpi9mr7fj-source.drv'
source>
source> trying https://github.com/egecelikci/navidrome-listenbrainz-plugin/archive/refs/tags/v1.0.1.tar.gz
source>   % Total    % Received % Xferd  Average Speed  Time    Time    Time   Current
source>                                  Dload  Upload  Total   Spent   Left   Speed
source>
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 1 second. 3 retries left.
source>
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 2 seconds. 2 retries left.
source>
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> Warning: Problem (retrying all errors). Retrying in 4 seconds. 1 retry left.
source>
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>   0      0   0      0   0      0      0      0                              0
source>
source>   0      0   0      0   0      0      0      0                              0
source> curl: (22) The requested URL returned error: 404
source> error: cannot download source from any mirror
```
