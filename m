From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ecryptfs: cannot see any files when mounting after upgrade
Date: Sat, 23 Jul 2016 22:03:15 +0000
Message-ID: <16766.c234743027@nixpkgs.nixlore.dev>
In-Reply-To: <16766@nixpkgs.nixlore.dev>
References: <16766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16766#issuecomment-234743027
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pippijn, for now you can do a `nixos-rebuild boot --rollback` to get back to a working system.
