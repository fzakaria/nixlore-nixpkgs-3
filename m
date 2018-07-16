From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] idris: Recurse into attrs, fix build and remove unneeded overrides
Date: Mon, 16 Jul 2018 07:50:02 +0000
Message-ID: <43444.r137324415@nixpkgs.nixlore.dev>
In-Reply-To: <43444@nixpkgs.nixlore.dev>
References: <43444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43444#pullrequestreview-137324415
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The clean up is very desirable to have, obviously. I'm not sure whether Idris packages should show up with `nix-env -qa`. Are these packages useful to users, i.e. can you install `nix-env -i idris-foo` and do something useful with it? If you can, then showing them on the index seems fine. If Idris packages need to be installed using a wrapper, like Haskell packages do, then showing them on the index make little sense IMHO.
