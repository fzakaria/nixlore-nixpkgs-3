From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: remove liblapackWithAtlas dependency
Date: Sun, 13 May 2018 16:41:19 +0000
Message-ID: <40430.c388639812@nixpkgs.nixlore.dev>
In-Reply-To: <40430@nixpkgs.nixlore.dev>
References: <40430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40430#issuecomment-388639812
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it is strange, lapack seems to be used in the code. https://salsa.debian.org/science-team/giac/blob/master/src/vecteur.cc#L13574
Not that it makes any difference, we could remove the `--enable-lapack` then.
