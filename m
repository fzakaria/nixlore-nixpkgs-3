From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add information about git-based pkgs
Date: Mon, 23 Feb 2015 21:00:20 +0000
Message-ID: <6539.c75630551@nixpkgs.nixlore.dev>
In-Reply-To: <6539@nixpkgs.nixlore.dev>
References: <6539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6539#issuecomment-75630551
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, from a technical point of view, both spellings are equally good (as far as nix-env is concerned). It will interpret `2015.02.23` like any other version number. `2015-02-23` will be interpreted as `2014` being the version number and `02-23` being an additional tag attached to it. That's why I find the first option more aesthetically pleasing in the context of `nix-env`. Ultimately, both approaches give the same observable behavior, though ...
