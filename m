From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jadx: init at 0.9.0
Date: Thu, 11 Apr 2019 02:32:54 +0000
Message-ID: <58232.c481941612@nixpkgs.nixlore.dev>
In-Reply-To: <58232@nixpkgs.nixlore.dev>
References: <58232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58232#issuecomment-481941612
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't build:
```
fixed-output derivation produced path '/nix/store/akm8d6sib5bj8vh22a7b5l942g217jdr-jadx-0.9.0.zip' with sha256 hash '07r2ahl31ys0492d0p2z5yg5vwk8impdd8j7ld7nr5h066388rij' instead of the expected hash '00yi5gfnz0zxkc4v405w5b8sg0x4xb2q5cai0v1gz2yzd7q9vx6j'
cannot build derivation '/nix/store/bbqjlhg4kxibigl6qrykh8vsm9aw08wl-jadx-bin-0.9.0.drv': 1 dependencies couldn't be built
```
