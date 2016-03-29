From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Tue, 29 Mar 2016 15:33:48 +0000
Message-ID: <14285.c202957734@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-202957734
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed when doing #14262 that flexget wouldn't automatically pick up the timezone without the TZ variable being set (or the file being present).I don't know if this is a fault of flexget, one of its modules or python. I admittedly should have looked into that first before going ahead with this PR, but as mentioned, I noticed it on Arch Linux, so I simply assumed that `/etc/timezone` was simply missing. I'm happy regardless of which way this goes.
