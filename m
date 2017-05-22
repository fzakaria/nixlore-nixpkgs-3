From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 15:45:18 +0000
Message-ID: <25990.c303139097@nixpkgs.nixlore.dev>
In-Reply-To: <25990@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#issuecomment-303139097
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp its up to you to choose as maintainer whether you maintain separate outputs or not. I suppose this package is not used as much as libxml2.

We should definitely find a better way. Because its not possible to modify outputs I think in the long term we might want to take the direction I took for `pythonPackages.tkinter`, i.e., copying the files from the `py` output into a new derivation.
