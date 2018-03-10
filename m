From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gfortran fails to build
Date: Sat, 10 Mar 2018 17:50:28 +0000
Message-ID: <36754.c372049237@nixpkgs.nixlore.dev>
In-Reply-To: <36754@nixpkgs.nixlore.dev>
References: <36754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36754#issuecomment-372049237
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fixes it for me :+1: 

`gfortran7` probably needs the same patch, maybe other things based on `gcc`/`wrapCC` (I'm not sure how all these parts work together).

Why isn't `patchShebangs` run by default by the way?
