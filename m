From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune: 1.1.1 -> 1.2.1
Date: Fri, 21 Sep 2018 09:11:47 +0000
Message-ID: <47074.c423468123@nixpkgs.nixlore.dev>
In-Reply-To: <47074@nixpkgs.nixlore.dev>
References: <47074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47074#issuecomment-423468123
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please address the regression on linux: this breaks `pyre`. Updating it to a more recent version (say 0.0.14) should help.
