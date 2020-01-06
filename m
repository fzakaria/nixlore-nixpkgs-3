From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs/misc/cups/drivers: add brother mfcl3770cdw
Date: Mon, 06 Jan 2020 20:13:53 +0000
Message-ID: <55531.c571295740@nixpkgs.nixlore.dev>
In-Reply-To: <55531@nixpkgs.nixlore.dev>
References: <55531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55531#issuecomment-571295740
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe this driver needs to follow the same form as `mfcl2740dwlpr`/`mfcl2740dwcupswrapper` and `mfcl8690cdwlpr`/`mfcl8690cdwcupswrapper`. If we later need to do the refactoring, we do it to all drivers at once.

While I'm aware that this PR takes a different approach I don't agree that it needs to follow the existing one. A further refactor could take this one as an example, or unify all of them to an even different one.
