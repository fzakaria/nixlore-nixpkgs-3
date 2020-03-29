From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Sun, 29 Mar 2020 15:52:15 +0000
Message-ID: <83419.c605657674@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-605657674
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup that's it; it was renamed a while ago:
https://github.com/Mic92/nixpkgs-review#nixpkgs-review

On the current master of NixPkgs, either attribute works, e.g.
```
$ nix-build -A nix-review -A nixpkgs-review
/nix/store/9ywlmbslln9va0i2kmbj9gz1bdc40a44-nixpkgs-review-2.2.0
/nix/store/9ywlmbslln9va0i2kmbj9gz1bdc40a44-nixpkgs-review-2.2.0
```

At any rate, can you check if `rippled` has an upgrade that we can do?
