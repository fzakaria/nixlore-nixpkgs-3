From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Fri, 03 Aug 2018 19:34:25 +0000
Message-ID: <44299.c410354638@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-410354638
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was probably discussed elsewhere before, but I really see no point in blocking aliases. Either we have them, and they should work interchangeably with the original names, or we  don't. 

Allowing them somewhere but not everywhere just causes confusion . 

If we want an eval check for aliases to get rid of them eventually, can't we just make it issue warnings instead of errors?
