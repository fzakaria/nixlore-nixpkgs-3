From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Fri, 09 Aug 2019 04:18:07 +0000
Message-ID: <43795.c519771014@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-519771014
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed another significant problem for stack projects, and other projects that reuse `survey.nix`, just now:

https://github.com/nh2/static-haskell-nix/pull/41

`pkgs` exported from `survey.nix` now correctly contains the final package set that includes `.a` files.
