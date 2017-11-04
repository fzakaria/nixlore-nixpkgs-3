From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdm: 1.8 -> 1.9.0.20170124
Date: Sat, 04 Nov 2017 10:54:58 +0000
Message-ID: <31238.c341887951@nixpkgs.nixlore.dev>
In-Reply-To: <31238@nixpkgs.nixlore.dev>
References: <31238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31238#issuecomment-341887951
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way I tried building with and without ` NIX_CFLAGS_COMPILE = "-Dbool=int" ` and the build log were identical.
