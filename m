From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] electron-cash: 3.1.6 -> 3.3.1
Date: Sun, 29 Jul 2018 21:01:17 +0000
Message-ID: <43390.c408705618@nixpkgs.nixlore.dev>
In-Reply-To: <43390@nixpkgs.nixlore.dev>
References: <43390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43390#issuecomment-408705618
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/44047 and https://github.com/NixOS/nixpkgs/issues/24256, it's a common qt issue. Maybe wrapping it with `qt5.qtbase` somehow will fix it. Ping @samueldr
