From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Starting postgresql demands that `/run/postgresql` exists
Date: Sat, 11 Apr 2020 03:40:14 +0000
Message-ID: <83770.c612315014@nixpkgs.nixlore.dev>
In-Reply-To: <83770@nixpkgs.nixlore.dev>
References: <83770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83770#issuecomment-612315014
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My suggestion is mainly that by default, it should work interactively without extra problems. But the NixOS module service can reconfigure it so that the directory is set somewhere else. Yes it is set by a compilation flag, but the NixOS module service can just configure the location according to its postgres service configuration file.
