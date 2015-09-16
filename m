From: "gridaphobe" <gridaphobe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use proper SDK and command-line tools on OS X 10.11
Date: Wed, 16 Sep 2015 00:29:58 +0000
Message-ID: <9809.c140587192@nixpkgs.nixlore.dev>
In-Reply-To: <9809@nixpkgs.nixlore.dev>
References: <9809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9809#issuecomment-140587192
X-GitHub-Login: gridaphobe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `.tdb` stuff is very strange, in the current version of XCode we have actual `.dylib`s in the SDKs. No wonder things are majorly broken on 10.11..

Based on https://forums.developer.apple.com/thread/4572 it seems that the `.tdb` files aren't actually supported by xcode (and presumably clang) yet. @pikajude do you know anything about this?
