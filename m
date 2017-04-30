From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: Move printing of warnings out of nix-evaluation
Date: Sun, 30 Apr 2017 20:02:07 +0000
Message-ID: <23592.c298253456@nixpkgs.nixlore.dev>
In-Reply-To: <23592@nixpkgs.nixlore.dev>
References: <23592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23592#issuecomment-298253456
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is RC and there is profile; in most configurations profile is used
only for new «login shells», and a random rxvt instance is not a login
shell.

Of course, with systemd having broken startx beyond repair, in NixOS you
realistically have a login shell only either via SSH or on an X-less 
computer.
