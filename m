From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Sun, 19 Feb 2017 07:57:58 +0000
Message-ID: <22774.r22654112@nixpkgs.nixlore.dev>
In-Reply-To: <22774@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#pullrequestreview-22654112
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> If we just set BYOBU_PYTHON, that stops it from trying to auto detect python in an impure way.

Good solution!

> I've squashed all the commits together, and tested this commit some. 

Please separate it into two commits, one for byobu, and another for newt explaining the version bump, and multiple outputs with snack going into `python-packages.nix`.

> I hope you don't mind combining your commits into mine like that.

No, that's no problem.
