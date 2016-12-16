From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Separate truely top-level code from per-bootstrapping-stage code
Date: Fri, 16 Dec 2016 15:55:31 +0000
Message-ID: <21209.c267625355@nixpkgs.nixlore.dev>
In-Reply-To: <21209@nixpkgs.nixlore.dev>
References: <21209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21209#issuecomment-267625355
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an overview of what the desired structure of the top-level functions and repository layout is?

In my opinion we should just move `python-packages.nix` to `pkgs/development/python-modules/default.nix`.
