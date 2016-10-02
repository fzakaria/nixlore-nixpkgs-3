From: "fstamour" <fstamour@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linenoise: init at git-2016-09-30
Date: Sun, 02 Oct 2016 06:19:23 +0000
Message-ID: <19117.c250956133@nixpkgs.nixlore.dev>
In-Reply-To: <19117@nixpkgs.nixlore.dev>
References: <19117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19117#issuecomment-250956133
X-GitHub-Login: fstamour
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I (manually, not using `substituteAll` yet) made the pkg-config's version and the nix package's version matches (good catch btw) and I removed the redundant `lib` and I squashed everything.

This is the first time I squash commits and I know I won't remember how, so just so I can retrace how I did it: [here is the StackOverflow I used](http://stackoverflow.com/a/5201642/1564493).
