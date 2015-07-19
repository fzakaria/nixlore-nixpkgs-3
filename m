From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: respect the `name` argument
Date: Sun, 19 Jul 2015 14:25:42 +0000
Message-ID: <8795.c122666136@nixpkgs.nixlore.dev>
In-Reply-To: <8795@nixpkgs.nixlore.dev>
References: <8795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8795#issuecomment-122666136
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor Ahm, weird. That’s the error that `baseNameOf` throws when the path contains no slashes, and that’s exactly why I have the workaround that adds a slash at the beginning until the proper fix is merged in Nix.

Can you re-run it with `--show-trace`?
