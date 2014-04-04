From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mailutils tests fail on stdenv-updates after switch to GCC 4.8.
Date: Fri, 04 Apr 2014 04:15:09 +0000
Message-ID: <887.c39530411@nixpkgs.nixlore.dev>
In-Reply-To: <887@nixpkgs.nixlore.dev>
References: <887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/887#issuecomment-39530411
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra says it's still broken [0].  bug-mailutils never got back to me.

When I first ran into the bug I fiddled a bit with the test scripts and couldn't figure out what was going on.  I guess I could try making mailutils use an earlier gcc, or bug bug-mailutils again.

Personally I don't care that much about the package; I've just uninstalled it for the time being.  So I'm okay with removing it.

[0] http://hydra.nixos.org/job/nixpkgs/trunk/mailutils.x86_64-linux
