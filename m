From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symbolic links should be checked for validity
Date: Mon, 13 Apr 2015 19:13:32 +0000
Message-ID: <7327.c92466605@nixpkgs.nixlore.dev>
In-Reply-To: <7327@nixpkgs.nixlore.dev>
References: <7327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7327#issuecomment-92466605
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we should use `cp -s` instead of `ln` to create symlinks.
