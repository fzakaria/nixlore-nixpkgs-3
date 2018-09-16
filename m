From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diagrams-builder pgf backend
Date: Sun, 16 Sep 2018 04:09:31 +0000
Message-ID: <46672.c421688767@nixpkgs.nixlore.dev>
In-Reply-To: <46672@nixpkgs.nixlore.dev>
References: <46672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46672#issuecomment-421688767
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Figured it out. I just needed to use `haskell.lib` instead of `haskellLib`, and `haskell.lib.doJailbreak` seems to do the trick. Unfortunately, the package is actually broken when jailbroken.
