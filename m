From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] mate: update to version 1.24.0
Date: Thu, 13 Feb 2020 22:06:02 +0000
Message-ID: <79939.r358586212@nixpkgs.nixlore.dev>
In-Reply-To: <79939@nixpkgs.nixlore.dev>
References: <79939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79939#pullrequestreview-358586212
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You're missing `mate-settings-daemon` in `marco`.

I did also notice they ported several projects to using meson
* https://github.com/mate-desktop/mate-desktop/blob/master/meson.build
* https://github.com/mate-desktop/marco/blob/master/meson.build
* https://github.com/mate-desktop/mate-backgrounds/blob/master/meson.build
* https://github.com/mate-desktop/mozo/blob/master/meson.build

It'd be cool to port to them.
