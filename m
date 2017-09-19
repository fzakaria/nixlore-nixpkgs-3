From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudatoolkit: Split output breaks inflexible build systems (TensorFlow)
Date: Tue, 19 Sep 2017 21:29:42 +0000
Message-ID: <29575.c330679267@nixpkgs.nixlore.dev>
In-Reply-To: <29575@nixpkgs.nixlore.dev>
References: <29575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29575#issuecomment-330679267
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about merging the different outputs together with [`symlinkJoin`](https://github.com/NixOS/nixpkgs/blob/ad16a82b83555bb73acc899d9dd66a9241ce5f05/pkgs/build-support/trivial-builders.nix#L76)?
