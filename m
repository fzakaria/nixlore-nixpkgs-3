From: "yurkobb" <yurkobb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mapmap: mark broken
Date: Sat, 13 Jul 2019 22:19:07 +0000
Message-ID: <49112.c511157765@nixpkgs.nixlore.dev>
In-Reply-To: <49112@nixpkgs.nixlore.dev>
References: <49112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49112#issuecomment-511157765
X-GitHub-Login: yurkobb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed the problem was OpenGL. If I run it through [nixGL](https://github.com/guibou/nixGL), it doesn't crash. I'm using nix on Fedora. Can someone confirm on NixOS?
