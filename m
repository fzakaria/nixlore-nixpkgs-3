From: "eli-schwartz" <eli-schwartz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] julia: 1.0.0 -> 1.0.1
Date: Sun, 21 Oct 2018 14:47:35 +0000
Message-ID: <48191.c431674977@nixpkgs.nixlore.dev>
In-Reply-To: <48191@nixpkgs.nixlore.dev>
References: <48191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48191#issuecomment-431674977
X-GitHub-Login: eli-schwartz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Julia disables the socket tests in one of their CI configs, none of which use `make test`. In my distro package for Arch Linux I blindly assumed that that meant the tests weren't ever expected to work at all, so I disabled them too...
