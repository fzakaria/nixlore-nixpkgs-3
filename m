From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hpmyroom: init at 11.1.0.0508
Date: Tue, 03 Sep 2019 16:12:35 +0000
Message-ID: <63125.c527529367@nixpkgs.nixlore.dev>
In-Reply-To: <63125@nixpkgs.nixlore.dev>
References: <63125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63125#issuecomment-527529367
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/63125/commits/f24ef244970bad6f0a72ac1855297343651a1c2c#r320353661.
I guess a binary app should be called with `libsForQt5.callPackage` and use `mkDerivation` which automatically add `wrapQtAppsHook` to inputs.
