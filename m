From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dvorak keyboard layout disappeared from NixOS/Xorg
Date: Mon, 15 May 2017 12:13:07 +0000
Message-ID: <25526.c301457048@nixpkgs.nixlore.dev>
In-Reply-To: <25526@nixpkgs.nixlore.dev>
References: <25526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25526#issuecomment-301457048
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re: user rules — given that the check is for the service, these are supposed to not be available.

Re: tests — that would also serve as the documentation for the parameter…

Maybe the check should just be dropped; the breakage it prevents is not that hard to recover from (X.org should stay in `us` layout and a single xkbmap is enough)
