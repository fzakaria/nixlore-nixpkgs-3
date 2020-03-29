From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: avldrums is packaged twice
Date: Sun, 29 Mar 2020 09:41:32 +0000
Message-ID: <83649.c605610173@nixpkgs.nixlore.dev>
In-Reply-To: <83649@nixpkgs.nixlore.dev>
References: <83649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83649#issuecomment-605610173
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh So by package set you mean just move them next to each other in all-packages?

BTW, not all of the above are plugins:
lv2: the library
lv2bm: an lv2 benchmarker
faust2lv2: a compiler to make lv2s with

There are also more lv2 plugins in nixpkgs.
