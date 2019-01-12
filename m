From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: problems with colorful emoji fonts
Date: Sat, 12 Jan 2019 13:06:34 +0000
Message-ID: <53139.c453746075@nixpkgs.nixlore.dev>
In-Reply-To: <53139@nixpkgs.nixlore.dev>
References: <53139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53139#issuecomment-453746075
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 > Have you looked at the fonts.fontconfig.confPackages NixOS option?

I've tried adding my font package (and existing twemoji-color-font, but doesn't work in any configuration) with config to `fonts.fontconfig.confPackages` (I didn't know it's possible to change internal options) and  it results  the same behaviour (only some emojis are displayed and also invalid font size in some apps with `fontconfig.penultimate.enable = true;`)

Unfortunately I have no idea how to debug fontconfig issues like this.
