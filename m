From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Solving #30396
Date: Fri, 02 Mar 2018 08:05:56 +0000
Message-ID: <35896.c369850558@nixpkgs.nixlore.dev>
In-Reply-To: <35896@nixpkgs.nixlore.dev>
References: <35896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35896#issuecomment-369850558
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where is the difference  between `/share/applications/emacsclient.desktop` and `${config.system.path}/share/applications/emacsclient.desktop`?

Edit: I made the changes. There is no way to specify the out path of `makeDesktopItem`, but  `makeDesktopItem` puts its `.desktop` file to `$out/share/applications/`. Now I'm even more interested in `${config.system.path}`
