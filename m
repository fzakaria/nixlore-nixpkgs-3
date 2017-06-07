From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conda: init at miniconda 4.3.11
Date: Wed, 07 Jun 2017 11:03:57 +0000
Message-ID: <26443.c306762454@nixpkgs.nixlore.dev>
In-Reply-To: <26443@nixpkgs.nixlore.dev>
References: <26443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26443#issuecomment-306762454
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm not too familiar with the "derivation" term. So how would the users use the different installers?

Something like this:
```
nix-env -iA miniconda3
load-conda-shell
conda-install
```
or
```
nix-env -iA conda
load-miniconda3-shell
conda-install
```
or
```
nix-env -iA conda
load-conda-shell
miniconda3-install
```
or something else? I mean, at what point and how users choose the installer?
