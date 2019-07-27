From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `qmake -query` gives wrong output
Date: Sat, 27 Jul 2019 13:08:34 +0000
Message-ID: <56357.c515682944@nixpkgs.nixlore.dev>
In-Reply-To: <56357@nixpkgs.nixlore.dev>
References: <56357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56357#issuecomment-515682944
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`qmake` is not expected to work correctly except in a Nix builder or an environment constructed with `qt.env`. Please re-open this issue if you can reproduce using `nix-build` or `qt.env`.
