From: "kamilchm" <kamilchm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove go version from name
Date: Tue, 13 Dec 2016 05:11:53 +0000
Message-ID: <21111.c266644678@nixpkgs.nixlore.dev>
In-Reply-To: <21111@nixpkgs.nixlore.dev>
References: <21111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21111#issuecomment-266644678
X-GitHub-Login: kamilchm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also wondering about renaming `buildGoPackage` to `buildGoApplication` like https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/python-packages.nix#L36 if we want to treat it as a convention.
