From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.pandoc-crossref: refactor disable tests for 0.3.2.1
Date: Wed, 19 Sep 2018 15:01:40 +0000
Message-ID: <46893.c422837653@nixpkgs.nixlore.dev>
In-Reply-To: <46893@nixpkgs.nixlore.dev>
References: <46893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46893#issuecomment-422837653
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel dumb for not spotting that! Thank you.

```
/* hackage-packages.nix is an auto-generated file -- DO NOT EDIT! */
```

I have made the changes and applied them in `configuration-nix.nix` as requested.

```
  # Author acknowleges test failing (change when no longer 0.3.2.1)
  # https://github.com/lierdakil/pandoc-crossref/issues/199
  pandoc-crossref = dontCheck super.pandoc-crossref;
```
