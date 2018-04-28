From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mopidy-iris: 3.14.2 -> 3.16.3
Date: Sat, 28 Apr 2018 03:04:35 +0000
Message-ID: <39011.c385135272@nixpkgs.nixlore.dev>
In-Reply-To: <39011@nixpkgs.nixlore.dev>
References: <39011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39011#issuecomment-385135272
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, strange. It didn't build for me without Tornado, and upstream now lists it in `setup.py`: https://github.com/jaedb/Iris/blob/8db6e15e3ef58e8b8aec4def259bb894e6d4abd1/setup.py#L30
