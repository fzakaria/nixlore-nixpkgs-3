From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gst-python: Use correct package set
Date: Mon, 31 Jul 2017 18:24:30 +0000
Message-ID: <27805.c319154196@nixpkgs.nixlore.dev>
In-Reply-To: <27805@nixpkgs.nixlore.dev>
References: <27805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27805#issuecomment-319154196
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be worth having the pythonPackages = self attribute for
all pythonPackages instead of just specific packages as it is at the
moment.

Could you elaborate what you mean? Python libraries have the their requirements as individual parameters. Python applications, which are not called via `python-packages.nix`, have `pythonPackages` or `python` as parameter to make sure we do not mix Python libraries of different Python versions/package sets.
