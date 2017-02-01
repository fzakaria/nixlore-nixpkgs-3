From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kmix: init at 16.12.1
Date: Wed, 01 Feb 2017 06:30:27 +0000
Message-ID: <22324.c276583224@nixpkgs.nixlore.dev>
In-Reply-To: <22324@nixpkgs.nixlore.dev>
References: <22324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22324#issuecomment-276583224
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> KMix website says GPL2(if my memory is right),

Source also mentions gpl2.

> How do you test the nix file? I tried nix-build but got some problems about missing arguments.

```nix-build -A kde5.kmix``` while inside the checked-out nixpkgs.

> OK, I got a rejection after squashing my commits

Yes, you will need to ```git push --force``` if you have squashed. If you've only been working on this from one machine, that's fine. It is indeed potentially dangerous if you are collaborating with others as you will overwrite their changes if you haven't pulled first.
