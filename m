From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeciv_qt: init at 2.6.0
Date: Tue, 25 Jun 2019 06:50:05 +0000
Message-ID: <63760.c505311027@nixpkgs.nixlore.dev>
In-Reply-To: <63760@nixpkgs.nixlore.dev>
References: <63760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63760#issuecomment-505311027
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I know. The autoreconfHook was added after because I was trying to make it discover qt5 on its own. Turns out that means the python script is run during build now which fails due to no /usr/bin/env. Give me 5 minutes.
