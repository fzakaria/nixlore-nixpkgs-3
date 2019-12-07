From: "teal77" <teal77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: package request: flutter
Date: Sat, 07 Dec 2019 13:11:55 +0000
Message-ID: <36759.c562850165@nixpkgs.nixlore.dev>
In-Reply-To: <36759@nixpkgs.nixlore.dev>
References: <36759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36759#issuecomment-562850165
X-GitHub-Login: teal77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not at the moment, I'm still trying to get the derivation working with XDG_RUNTIME_DIR. (and it isn't working for some reason).
As for PR, keep in mind, they have to support windows and macos with the exact same release so they might not accept linux specific patches. ie Pointing lockfile to /tmp or XDG dirs.

By the way, I believe the patches we did are acceptable for the moment. It's only 4 changes. Two of which are commenting out a line. Is there any reason to bother upstream with this?
