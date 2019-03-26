From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Slack depends on wget
Date: Tue, 26 Mar 2019 23:56:24 +0000
Message-ID: <58274.c476901361@nixpkgs.nixlore.dev>
In-Reply-To: <58274@nixpkgs.nixlore.dev>
References: <58274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58274#issuecomment-476901361
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIUI, #58273 is the issue about the crash itself.

This issue looks like it is about how their crash handler is hardcoded to use `/usr/bin/wget` which isn't part of the dependencies.
