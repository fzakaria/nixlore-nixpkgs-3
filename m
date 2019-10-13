From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad: 5.1.2 -> 5.1.4
Date: Sun, 13 Oct 2019 13:42:25 +0000
Message-ID: <69584.c541419613@nixpkgs.nixlore.dev>
In-Reply-To: <69584@nixpkgs.nixlore.dev>
References: <69584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69584#issuecomment-541419613
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've picked these commits now, they allow me to run a very basic simulation, update kicad and disable the aarch64 build.
pick 06516fe13ad kicad: 5.1.2 -> 5.1.4
pick 0f39c86bdc7 kicad: mark is broken on aarch64 due to some neon issue.
pick 95a7a83df70 kicad: partial fix for the ngspice segfault
