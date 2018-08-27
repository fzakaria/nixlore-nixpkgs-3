From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] weechat-matrix-bridge: init at 2017-03-28
Date: Mon, 27 Aug 2018 09:59:51 +0000
Message-ID: <28738.c416177777@nixpkgs.nixlore.dev>
In-Reply-To: <28738@nixpkgs.nixlore.dev>
References: <28738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28738#issuecomment-416177777
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might want to use `symlinkJoin` for that. Otherwise I don't think the solution is inherently bad. Its pretty much the same thing python does. Any reason you haven't upstreamed those changes yet? They should even be backwards compatible if you do get around to make the change in weechat right?
