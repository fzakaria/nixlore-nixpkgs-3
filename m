From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Weird DBUS_SESSION_BUS_ADDRESS breaks applications that use dbus
Date: Mon, 02 Mar 2020 08:59:12 +0000
Message-ID: <68498.c593293188@nixpkgs.nixlore.dev>
In-Reply-To: <68498@nixpkgs.nixlore.dev>
References: <68498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68498#issuecomment-593293188
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb This is now fixed in the newest taffybar 3.2.2 as it has been fixed in the haskell-dbus library.

taffybar is (for unrelated ghc 8.8 reasons) marked as broken in nixpkgs, but all of the build issues have been resolved and 3.2.2 should be unbroken and available soon.
