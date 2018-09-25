From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podofo: fix library linkage on Darwin
Date: Tue, 25 Sep 2018 18:59:00 +0000
Message-ID: <47214.c424461610@nixpkgs.nixlore.dev>
In-Reply-To: <47214@nixpkgs.nixlore.dev>
References: <47214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47214#issuecomment-424461610
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this tip. I am rather new to Nix, so I did not know about `stdenv.lib.optionalString`. I fixed the pull request.
