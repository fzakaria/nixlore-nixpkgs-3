From: "coreyoconnor" <coreyoconnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: keybase fails to start
Date: Sun, 03 Nov 2019 03:09:28 +0000
Message-ID: <72324.c549101015@nixpkgs.nixlore.dev>
In-Reply-To: <72324@nixpkgs.nixlore.dev>
References: <72324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72324#issuecomment-549101015
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Funny enough: I learned about this aspect the same day you posted the issue. :)

Systemd units also have a `ConditionGroup` which I suspect is more appropriate that `@system`. I haven't checked in detail, but I'm fairly sure we could change keybase to use `ConditionGroup` and have a more reliable experience.
