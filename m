From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tockloader: init at v1.4.0
Date: Sun, 03 May 2020 19:39:19 +0000
Message-ID: <80829.r404650688@nixpkgs.nixlore.dev>
In-Reply-To: <80829@nixpkgs.nixlore.dev>
References: <80829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80829#pullrequestreview-404650688
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is this only meant to be use as an application? (E.g `$ tockloader .... `)? If so, then it probably doesn't belong in `python-modules`. See https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#buildpythonapplication-function
