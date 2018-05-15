From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC] pythonPackages.libnl: init+bump at 3.4.0
Date: Tue, 15 May 2018 02:07:56 +0000
Message-ID: <40470.c389019716@nixpkgs.nixlore.dev>
In-Reply-To: <40470@nixpkgs.nixlore.dev>
References: <40470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40470#issuecomment-389019716
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It looks like we have a name collision here. Is something else importing libnl in pythonPackages?
> There should not be this many rebuilds.

The rebuild is triggered only if the derivation .drv file changes right ? could my addition of  the `version` field in the derivation have triggered this ? many things depend on netlink (not sure though if they depend specifically from libnl though).
