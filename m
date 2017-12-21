From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-bitcoinlib: init at 0.9.0
Date: Thu, 21 Dec 2017 20:11:51 +0000
Message-ID: <32948.c353446663@nixpkgs.nixlore.dev>
In-Reply-To: <32948@nixpkgs.nixlore.dev>
References: <32948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32948#issuecomment-353446663
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: 

```
nix-shell --pure -p python3Packages.bitcoinlib --run 'python3 -c "import bitcoin.rpc"'
```
