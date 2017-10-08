From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Sun, 08 Oct 2017 15:29:41 +0000
Message-ID: <15083.c335014361@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-335014361
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor thanks for the hint, did not know NixOS doesn't use mlocate by default. 👍

…but I can reproduce this issue regardless of whether I use mlocate or findutils, and, as I just noted, regardless of `boot.tmpOnTmpfs` setting. 😦
