From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Font looks different + really bad kerning
Date: Fri, 15 Jul 2016 11:57:44 +0000
Message-ID: <16978.c232933835@nixpkgs.nixlore.dev>
In-Reply-To: <16978@nixpkgs.nixlore.dev>
References: <16978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16978#issuecomment-232933835
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Truth be told, I like better an idea of making `/etc` fully static, with several files (like `/etc/passwd` when `mutableUsers = true`) explicitly set as symlinks to somewhere (`/var/lib/etc`?).  This simplifies the whole bookkeeping a lot, but however is a radical move. I'm eager to try implementing this but we need to survey possible cases when people manually change something in `/etc`. Maybe I'll get a chance asking in the ML...
