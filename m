From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using prebuilt CLR binaries?
Date: Wed, 25 Sep 2019 22:23:46 +0000
Message-ID: <34781.c535247296@nixpkgs.nixlore.dev>
In-Reply-To: <34781@nixpkgs.nixlore.dev>
References: <34781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34781#issuecomment-535247296
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

probably not relevant anymore, but you will most likely need to do `dontPatchelf = true;` as well, otherwise the fixup phase may affect it.
