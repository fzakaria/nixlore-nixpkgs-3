From: "mehuman" <mehuman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libu2f-host not installing udev rules
Date: Tue, 18 Sep 2018 21:15:59 +0000
Message-ID: <46853.c422558260@nixpkgs.nixlore.dev>
In-Reply-To: <46853@nixpkgs.nixlore.dev>
References: <46853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46853#issuecomment-422558260
X-GitHub-Login: mehuman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Solved. Adding answer here if someone else needs it.

Had to add `hardware.u2f.enable = true;` to my config.
