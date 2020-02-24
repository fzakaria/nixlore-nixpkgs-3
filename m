From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ettercap: fix pango not finding hb.h from harfbuzz
Date: Mon, 24 Feb 2020 17:34:36 +0000
Message-ID: <75789.c590454978@nixpkgs.nixlore.dev>
In-Reply-To: <75789@nixpkgs.nixlore.dev>
References: <75789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75789#issuecomment-590454978
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I pushed this in b9f7819bd337491b0dda0ee6962653ef5d1a19b5 (with an additional TODO).

It should work with the next release / https://github.com/Ettercap/ettercap/commit/02960cbc8a7993819f9a03681066602db838837d but `NIX_CFLAGS_COMPILE` should be fine for the meantime (it's hacky but definitely way better than a broken build and cherry-picking patches can sometimes also cause problems).
