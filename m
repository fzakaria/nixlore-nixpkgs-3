From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: extracting package information from PyPI (WIP)
Date: Thu, 10 Dec 2015 14:04:17 +0000
Message-ID: <11587.c163628320@nixpkgs.nixlore.dev>
In-Reply-To: <11587@nixpkgs.nixlore.dev>
References: <11587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11587#issuecomment-163628320
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

initially i was parsing wheel's `metadata.json` but found this very error prone. i got much better results with above described way.

i'm not saying info about dependencies in `metadata.json` is useless but that it will take us quite an effort to get it right. also we can add it at any time alongside current solution.
