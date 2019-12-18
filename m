From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muse: Use wrapQtAppsHook
Date: Wed, 18 Dec 2019 04:12:51 +0000
Message-ID: <75405.c566859409@nixpkgs.nixlore.dev>
In-Reply-To: <75405@nixpkgs.nixlore.dev>
References: <75405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75405#issuecomment-566859409
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> an action we will need to undo soon

#71089 won’t require us to undo this; it leaves Qt `mkDerivation` as a compatibility wrapper. (Also “soon” is unclear to me.)

Nonetheless, in the interest of getting something done, here’s a version with `wrapQtAppsHook` instead. Feel free to merge either this or the [Qt `mkDerivation` version](https://github.com/NixOS/nixpkgs/commit/f8b0a9a2c59015947a6abd482f1347c67acdd71a).
