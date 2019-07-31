From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coqPackages.flocq: 3.1.0 -> 3.2.0
Date: Wed, 31 Jul 2019 08:20:00 +0000
Message-ID: <65544.r268852404@nixpkgs.nixlore.dev>
In-Reply-To: <65544@nixpkgs.nixlore.dev>
References: <65544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65544#pullrequestreview-268852404
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That may not be the official way of getting the release, but given that Flocq is now developed on Inria's GitLab, I would use the source URL

```nix
"https://gitlab.inria.fr/flocq/flocq/-/archive/flocq-${version}.tar.gz"
```

which would avoid having a `uid` parameter to update.
