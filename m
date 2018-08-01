From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs tarball: using ag alias breaks eval-release.nix check
Date: Wed, 01 Aug 2018 15:00:20 +0000
Message-ID: <44299.c409605807@nixpkgs.nixlore.dev>
In-Reply-To: <44299@nixpkgs.nixlore.dev>
References: <44299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44299#issuecomment-409605807
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fine with me but ofborg needs to catch these so we don't accidentally block the channel. 
The PR was less than a day old, so I guess ofborg should be modified to reject aliases.
