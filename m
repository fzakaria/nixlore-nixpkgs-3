From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-fay haskell-fayBase
Date: Mon, 28 Apr 2014 20:59:54 +0000
Message-ID: <2294.c41612896@nixpkgs.nixlore.dev>
In-Reply-To: <2294@nixpkgs.nixlore.dev>
References: <2294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2294#issuecomment-41612896
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand that correctly: The build of `haskell-fay` needs `--base-path=${fayBase}` passed at configure time? If that's the case, then I can make the necessary change in cabal2nix.
