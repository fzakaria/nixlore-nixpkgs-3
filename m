From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Tue, 25 Nov 2014 05:40:44 +0000
Message-ID: <5101.c64312931@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-64312931
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just tried two values for `videoDrivers`:
- If I set it to `[ "ati_unfree" ]`, then I see the log message described in https://github.com/NixOS/nixpkgs/issues/4923 .  I didn't see whether X started
- If I set it to `[ "ati" ]`, I see the problem I described in this bug.
