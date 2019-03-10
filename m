From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell developPackage error: creating directory '/nix/var
Date: Sun, 10 Mar 2019 17:19:00 +0000
Message-ID: <45775.c471325338@nixpkgs.nixlore.dev>
In-Reply-To: <45775@nixpkgs.nixlore.dev>
References: <45775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45775#issuecomment-471325338
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got this error for a different reason.

I had my Haskell package named differently (e.g. `nix-batch`) from the directory it was in (e.g. `nix-batch-hs`)

I read the code and realised it expects the directory to be named the same. In my case I just renamed the directory.
