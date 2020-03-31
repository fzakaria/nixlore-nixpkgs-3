From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: stack overflow (possible infinite recursion) depending on type of git checkout
Date: Tue, 31 Mar 2020 00:00:28 +0000
Message-ID: <42379.c606314839@nixpkgs.nixlore.dev>
In-Reply-To: <42379@nixpkgs.nixlore.dev>
References: <42379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42379#issuecomment-606314839
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you just need a larger limit?  If you can't find a larger `ulimit -s` value that works, that makes it seem like maybe this *isn't* always due to https://github.com/NixOS/nix/issues/2147, which would be important to learn.
