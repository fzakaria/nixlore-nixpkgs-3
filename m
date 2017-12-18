From: "ixmatus" <ixmatus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: Daedalus wallet
Date: Mon, 18 Dec 2017 19:37:29 +0000
Message-ID: <32516.c352535308@nixpkgs.nixlore.dev>
In-Reply-To: <32516@nixpkgs.nixlore.dev>
References: <32516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32516#issuecomment-352535308
X-GitHub-Login: ixmatus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I used this, to get a node I could run:

```
nix-build --attr connect.mainnetWallet -o connect-to-mainnet release.nix
```

Note though that script has a bug in it that is fixed by my pull request here: https://github.com/input-output-hk/cardano-sl/pull/2083
