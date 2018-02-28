From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python bibtexparser broken on unstable
Date: Wed, 28 Feb 2018 15:04:21 +0000
Message-ID: <35430.c369267392@nixpkgs.nixlore.dev>
In-Reply-To: <35430@nixpkgs.nixlore.dev>
References: <35430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35430#issuecomment-369267392
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
git checkout origin/staging
nix-env -f . -iA python3Packages.bibtexparser
```

works
