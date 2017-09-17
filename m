From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enchant fails to find aspellWithDicts dictionaries
Date: Sun, 17 Sep 2017 09:50:06 +0000
Message-ID: <29429.c330032894@nixpkgs.nixlore.dev>
In-Reply-To: <29429@nixpkgs.nixlore.dev>
References: <29429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29429#issuecomment-330032894
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Out of curiosity, is it possible to integrate single packages like I wanted to do with import in configuration.nix?

You can indeed import Nix expressions, however, if you want to import packages from say another Nixpkgs version/tree, then you best import that Nixpkgs, and then the correct attribute from that set.

Fixed with #29465 so closing.
