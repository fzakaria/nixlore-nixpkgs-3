From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python.pkgs.thumbor: fix package
Date: Wed, 07 Jun 2017 03:20:46 +0000
Message-ID: <26437.c306675290@nixpkgs.nixlore.dev>
In-Reply-To: <26437@nixpkgs.nixlore.dev>
References: <26437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26437#issuecomment-306675290
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on the exact error you're getting. Take a look at #26411 for an example of a package that had to change because of the `argparse` removal. Is the error you're getting actually coming from `nix-build` or from a Python build tool that `nix-build` calls?
