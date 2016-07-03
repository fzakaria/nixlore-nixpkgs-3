From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package fhem (home automation server)
Date: Sun, 03 Jul 2016 12:37:26 +0000
Message-ID: <16675.c230151391@nixpkgs.nixlore.dev>
In-Reply-To: <16675@nixpkgs.nixlore.dev>
References: <16675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16675#issuecomment-230151391
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the typical way to solve issues like this is by wrapping the program with PERL5LIB environment variable. See example here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/munin/default.nix#L106-118.
