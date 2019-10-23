From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: use python3
Date: Wed, 23 Oct 2019 13:08:39 +0000
Message-ID: <71742.c545434937@nixpkgs.nixlore.dev>
In-Reply-To: <71742@nixpkgs.nixlore.dev>
References: <71742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71742#issuecomment-545434937
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, the upstream effort has been going on for some time (since sage is big and has many python dependencies). At this point sage is mostly usable with py3, but there are a handful of remaining issues and the officially supported version is still py2. There is good progress, the switch to py3  is likely to happen in one of the next two releases. I don't think we should switch before that.

If you're interested, here's the upstream metaticket: https://trac.sagemath.org/ticket/15530
