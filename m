From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nftables service cannot be restarted due to checkscript
Date: Mon, 11 May 2020 00:21:18 +0000
Message-ID: <24318.c626413136@nixpkgs.nixlore.dev>
In-Reply-To: <24318@nixpkgs.nixlore.dev>
References: <24318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24318#issuecomment-626413136
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that even the above isn't solution isn't completely reliable due to an apparent [Docker bug](https://github.com/moby/moby/issues/35777).
