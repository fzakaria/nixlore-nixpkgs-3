From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: make ctrl-alt-del target configurable.
Date: Mon, 25 Jan 2016 17:59:45 +0000
Message-ID: <12612.c174603875@nixpkgs.nixlore.dev>
In-Reply-To: <12612@nixpkgs.nixlore.dev>
References: <12612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12612#issuecomment-174603875
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a bit more input: I did an implementation that allowed blacklisting upstream units and then made a target that had "poweroff.target" as its "wants". That didn't really do anything, though. I saw systemd disabling swap but then thought it was "done".
