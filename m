From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "update-locatedb.service: Failed at step NAMESPACE spawning"
Date: Sun, 08 Oct 2017 12:28:14 +0000
Message-ID: <15083.c335003289@nixpkgs.nixlore.dev>
In-Reply-To: <15083@nixpkgs.nixlore.dev>
References: <15083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15083#issuecomment-335003289
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still a problem on NixOS 17.09: locate doesn't work with `boot.tmpOnTmpfs = true;`.
