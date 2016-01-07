From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging Swift
Date: Thu, 07 Jan 2016 00:01:03 +0000
Message-ID: <11463.c169503705@nixpkgs.nixlore.dev>
In-Reply-To: <11463@nixpkgs.nixlore.dev>
References: <11463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11463#issuecomment-169503705
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got reallly close, it compiled and everything. I just need to do the final 1% of wrapping some LD library paths if I remember correctly. I've updated the gist: https://gist.github.com/jb55/cfe98b39cc64a473fd93

for testing I was doing this:

$ nix-shell
$ genericBuild

and after that I was running `./utils/build-script` manually.
