From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncurses: 6.0-20170729 -> 6.0-20170902
Date: Thu, 07 Sep 2017 08:25:50 +0000
Message-ID: <29065.c327728250@nixpkgs.nixlore.dev>
In-Reply-To: <29065@nixpkgs.nixlore.dev>
References: <29065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29065#issuecomment-327728250
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please change the target branch from `master` to `staging`, since ncurses will issue a lot of rebuilds, which we usually want to avoid happen on `master` first.
