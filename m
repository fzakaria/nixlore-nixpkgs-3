From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postfix relies on /bin/sh being a symlink to bash
Date: Thu, 31 Dec 2015 11:51:28 +0000
Message-ID: <12046.c168181760@nixpkgs.nixlore.dev>
In-Reply-To: <12046@nixpkgs.nixlore.dev>
References: <12046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12046#issuecomment-168181760
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, it's fine to have the patch in Nixpkgs since it fixes a real problem for people who use Nix on a system that doesn't have `bash` at `/bin/sh`. I merged it a moment ago. It would be nice to have this fixed upstream of course -- also see my comments at https://github.com/NixOS/nixpkgs/pull/12047#issuecomment-168181653.
