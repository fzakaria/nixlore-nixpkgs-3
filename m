From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rambox: fix hash
Date: Sat, 28 Dec 2019 18:20:04 +0000
Message-ID: <76618.c569440144@nixpkgs.nixlore.dev>
In-Reply-To: <76618@nixpkgs.nixlore.dev>
References: <76618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76618#issuecomment-569440144
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 

> If that hash changes regularly: shouldn't we modify the build process (e.g. by explicitly pinning all dependencies with yarn2nix) to avoid that kind of issues in the future?

You may also ask @yegortimoshenko who made the initial change to build the package from sources https://github.com/NixOS/nixpkgs/commit/cc04a30b6e14c4a6b2353766c8e22a6e96d30e76#diff-e050512a02b477d65d7a053a4ccb5931
Or @Mic92 who used this package
