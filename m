From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `intero` is broken: `stack` cannot run `intero`
Date: Fri, 30 Dec 2016 17:00:23 +0000
Message-ID: <21495.c269794987@nixpkgs.nixlore.dev>
In-Reply-To: <21495@nixpkgs.nixlore.dev>
References: <21495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21495#issuecomment-269794987
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You need to let stack manage your haskell packages if you want to use intero. Don't add the intero haskell package to the dependencies, the intero emacs mode should install a suitable version of it into your stack environment automatically.
