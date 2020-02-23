From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.importlib-metadata: 1.3.0 -> 1.5.0
Date: Sun, 23 Feb 2020 13:20:44 +0000
Message-ID: <80893.c590068146@nixpkgs.nixlore.dev>
In-Reply-To: <80893@nixpkgs.nixlore.dev>
References: <80893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80893#issuecomment-590068146
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: `python37Packages.importlib-metadata` builds, but not 27,35,36 or 38 (I think 38 is expected, since this package is obsoleted by a builtin library in python3.8).
