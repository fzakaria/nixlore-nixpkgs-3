From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: 0.12.20 -> 0.12.28
Date: Wed, 23 Mar 2016 17:01:06 +0000
Message-ID: <14126.c200442422@nixpkgs.nixlore.dev>
In-Reply-To: <14126@nixpkgs.nixlore.dev>
References: <14126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14126#issuecomment-200442422
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks about right, but do try running it, and fill out the checklist up on top as much as possible.

Seems to be working as expected, but I've only a nix os server to try it out.

> Whence the mesa_noglu dependency?

Without it factorio cannot start because of a missing `libGL.so.1`.
