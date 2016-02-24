From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS-only packages in nixpkgs
Date: Wed, 24 Feb 2016 08:16:56 +0000
Message-ID: <13402.c188134979@nixpkgs.nixlore.dev>
In-Reply-To: <13402@nixpkgs.nixlore.dev>
References: <13402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13402#issuecomment-188134979
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - Prevent installation of packages providing services and drivers; since newcomers will try to put `apache` or the NVIDIA driver into `systemPackages`, which doesn't work either.

I think having Apache in your systemPackages can sometimes be useful,
though. If only for ab…
