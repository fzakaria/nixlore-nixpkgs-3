From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.09 Zero Hydra Failures
Date: Sun, 09 Sep 2018 09:35:21 +0000
Message-ID: <45960.c419702838@nixpkgs.nixlore.dev>
In-Reply-To: <45960@nixpkgs.nixlore.dev>
References: <45960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45960#issuecomment-419702838
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Haskell `safe-money` package was split into 4.   If we bump the version of `safe-money` all the build failures of `safe-money-*` should be fixed! I don't have a computer at the moment but I thought I'd describe the issue so someone can get another 5 packages building in 18.09 :)
