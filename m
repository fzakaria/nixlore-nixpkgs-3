From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: reloading sway crashes stuff
Date: Wed, 19 Oct 2022 08:29:03 +0000
Message-ID: <87962.c1283626157@nixpkgs.nixlore.dev>
In-Reply-To: <87962@nixpkgs.nixlore.dev>
References: <87962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87962#issuecomment-1283626157
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i recently found this https://major.io/2022/05/24/sway-reload-causes-a-firefox-crash/

TLDR; do not use `xkb_numlock` without specific device ID (NOT category), probably applies to other `xkb_*` options, but `xkb_layout` seems fine.
