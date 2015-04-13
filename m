From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symbolic links should be checked for validity
Date: Mon, 13 Apr 2015 19:14:40 +0000
Message-ID: <7327.c92466819@nixpkgs.nixlore.dev>
In-Reply-To: <7327@nixpkgs.nixlore.dev>
References: <7327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7327#issuecomment-92466819
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe we should use cp -s instead of ln to create symlinks.

That would be a good start, but we don't have control over what `make`, etc. are doing.
