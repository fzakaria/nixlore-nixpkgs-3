From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: Enable swiftshader by default.
Date: Wed, 25 Mar 2020 02:35:42 +0000
Message-ID: <83304.c603606571@nixpkgs.nixlore.dev>
In-Reply-To: <83304@nixpkgs.nixlore.dev>
References: <83304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83304#issuecomment-603606571
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally I think it would be nice to remove this line to keep it as simple as possible (i.e. we only set values where we differ from the default), but that's optional. The upstream default can be seen [here](https://source.chromium.org/chromium/chromium/src/+/80.0.3987.149:ui/gl/BUILD.gn;l=15?originalUrl=https:%2F%2Fcs.chromium.org%2F).

I have now also re-built it with that change pushed, still works.

Ready to merge from my side.
