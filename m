From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: enable webrender
Date: Sat, 09 Dec 2017 23:58:44 +0000
Message-ID: <32515.c350514427@nixpkgs.nixlore.dev>
In-Reply-To: <32515@nixpkgs.nixlore.dev>
References: <32515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32515#issuecomment-350514427
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this!

As far as i know the webrender code is still not finalized? Wouldn't `--enable-webrender=build` be a better option? That builds webrender support but doesn't enable (read: eventually break) firefox.

You can still enable it (in a build with `=build`) using `gfx.webrender.enabled` in `about:config`. `about:support` will tell you if it is built-in and/or enabled.
