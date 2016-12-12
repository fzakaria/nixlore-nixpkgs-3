From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv 3.1.0: add patch fixing python use of FlannBasedMatcher.add
Date: Mon, 12 Dec 2016 21:20:43 +0000
Message-ID: <21086.c266556237@nixpkgs.nixlore.dev>
In-Reply-To: <21086@nixpkgs.nixlore.dev>
References: <21086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21086#issuecomment-266556237
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's a bug that stops `FlannBasedMatcher` working from the python bindings and upstream hasn't made a release for quite a while, so this is the only way of having a working python `FlannBasedMatcher` in nix. And as for applications, well, there aren't any applications in nix depending on opencv, so I guess that would make opencv the application itself, no?
