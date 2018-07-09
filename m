From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] del mesa-darwin: fossil (2012 version)
Date: Mon, 09 Jul 2018 09:04:16 +0000
Message-ID: <43145.c403411057@nixpkgs.nixlore.dev>
In-Reply-To: <43145@nixpkgs.nixlore.dev>
References: <43145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43145#issuecomment-403411057
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. Than in fact I can avoid this versions situation.

1. Also new `mesa` can be built with `meson`. If you can write a hint how to correctly make right overload of `nativeBuildInputs` for `mesa-darwin`, so I would be sure and go the right path on next resubmit. 

2. I would submit pull request version with both `mesa` and moving legacy stuff to `mesa-darwin`, so that chain would work with current Nix `mesa-darwin`.

3. Then would open issue for `mesa-darwin`, because there is none at the moment.
