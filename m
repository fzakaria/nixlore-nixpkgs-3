From: "reckbo" <reckbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-joblib-0.9.4 test fails on darwin
Date: Thu, 30 Jun 2016 12:49:11 +0000
Message-ID: <16611.c229648202@nixpkgs.nixlore.dev>
In-Reply-To: <16611@nixpkgs.nixlore.dev>
References: <16611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16611#issuecomment-229648202
X-GitHub-Login: reckbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, now I know you have to use nix-shell to load python libraries.  Just adding here that

```
nix-shell -p python27Packages.joblib
```

gives the same error.
