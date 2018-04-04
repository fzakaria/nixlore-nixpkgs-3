From: "fare" <fare@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monthly update for Gambit and Gerbil
Date: Wed, 04 Apr 2018 11:45:22 +0000
Message-ID: <38365.c378571925@nixpkgs.nixlore.dev>
In-Reply-To: <38365@nixpkgs.nixlore.dev>
References: <38365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38365#issuecomment-378571925
X-GitHub-Login: fare
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so I resolved the merge conflict, which was just this linux vs unix issue. I'm glad to use unix. I haven't tested on anything but Linux, so expect some breakage or bitrot on some unix target somehow, even though the code is portable and has been known to run on OpenBSD, macOS, Windows, etc.
