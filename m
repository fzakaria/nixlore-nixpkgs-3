From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: introduce a patches file in <pkg>/nix-support/
Date: Sat, 15 Jun 2019 14:03:50 +0000
Message-ID: <61974.c502369597@nixpkgs.nixlore.dev>
In-Reply-To: <61974@nixpkgs.nixlore.dev>
References: <61974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61974#issuecomment-502369597
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  in such a file we would dump the list of patches filenames.

For that to be useful it would need to be the store paths. We don't really want to keep those on the system as they're build-time inputs.

I think this approach is incomplete, and think we better put effort into supporting pure evaluation so the expressions can be stored.
