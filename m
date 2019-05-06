From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.aiorpcx: 0.10.5 -> 0.13.5
Date: Mon, 06 May 2019 21:09:28 +0000
Message-ID: <59641.r234203494@nixpkgs.nixlore.dev>
In-Reply-To: <59641@nixpkgs.nixlore.dev>
References: <59641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59641#pullrequestreview-234203494
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

It needs a new release of Electrum, for now:
```shell
  Collecting aiorpcx<0.11,>=0.9 (from Electrum==3.3.4)
    Could not find a version that satisfies the requirement aiorpcx<0.11,>=0.9 (from Electrum==3.3.4) (from versions: )
```
