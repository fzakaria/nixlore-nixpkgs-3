From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spideroak: 7.1.0 -> 7.3.0
Date: Mon, 25 Feb 2019 00:02:41 +0000
Message-ID: <55010.r207181459@nixpkgs.nixlore.dev>
In-Reply-To: <55010@nixpkgs.nixlore.dev>
References: <55010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55010#pullrequestreview-207181459
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
fixed-output derivation produced path '/nix/store/irq9g129qrc9gs560mvxsjd9hivzi7cp-SpiderOakONE-7.3.0-slack_tar_x64.tgz' with sha256 hash '1igf0pkkr4dmwnyvbx18fkdvd8k4g2vnwsbw47qimj5whfrs4v3d' instead of the expected hash '14sp1yh794169ag089sscjq18gjv2rfzdf43jlp60wx6k392ykx5'
cannot build derivation '/nix/store/5ks1bhh51saic33cqbhg2acir85lv87z-spideroak-7.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yxdpsx8pand4a2naa78qbn1plgar32kv-env.drv': 1 dependencies couldn't be built
```

Looks like the hash might be incorrect. It doesn't build for me at least.

I think all the architecture stuff at the top can be removed.
