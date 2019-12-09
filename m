From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.niv: 0.1.1 -> 0.2.6 (fix build under 19,09)
Date: Mon, 09 Dec 2019 00:01:32 +0000
Message-ID: <75248.c563013142@nixpkgs.nixlore.dev>
In-Reply-To: <75248@nixpkgs.nixlore.dev>
References: <75248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75248#issuecomment-563013142
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rycee Thanks for fixing this!

@peti I think this is alright to be merged.  It is currently broken on 19.09, so it is unlikely anyone is depending on the old 0.1.1 version.

Also, I think before you said it was okay to directly edit `hackage-packages.nix` on the release branches.  If this ends up causing problems, let me know and we can revert it.
