From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ring-daemon: init at 2017-07-11
Date: Thu, 13 Jul 2017 17:25:33 +0000
Message-ID: <27311.c315145977@nixpkgs.nixlore.dev>
In-Reply-To: <27311@nixpkgs.nixlore.dev>
References: <27311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27311#issuecomment-315145977
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis can't complete if there are large rebuilds going on.  In general, if the failure doesn't look related to your change, ignore it.

But please consider enabling sandboxing when testing locally, it helps identify implicit dependencies.
