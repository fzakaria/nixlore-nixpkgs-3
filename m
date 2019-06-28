From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsCross.armv7l-hf-multiplatform.talloc fails to build on aarch64
Date: Fri, 28 Jun 2019 20:38:21 +0000
Message-ID: <63043.c506869527@nixpkgs.nixlore.dev>
In-Reply-To: <63043@nixpkgs.nixlore.dev>
References: <63043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63043#issuecomment-506869527
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weirdly I am not getting this anymore:

```
nix build nixpkgs.pkgsCross.armv7l-hf-multiplatform.talloc
```

works. can you try again @thra11. I have no idea why it would be fixed
