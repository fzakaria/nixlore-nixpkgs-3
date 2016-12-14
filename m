From: "kierdavis" <kierdavis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd.service does not shut down cleanly
Date: Wed, 14 Dec 2016 13:26:16 +0000
Message-ID: <21136.c267033004@nixpkgs.nixlore.dev>
In-Reply-To: <21136@nixpkgs.nixlore.dev>
References: <21136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21136#issuecomment-267033004
X-GitHub-Login: kierdavis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm that ntpd is defunct at startup and that strace gives the same output as in @areina's comment.
