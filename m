From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: improve our downstream patch situation
Date: Tue, 27 Oct 2020 10:20:02 +0000
Message-ID: <80038.c717138937@nixpkgs.nixlore.dev>
In-Reply-To: <80038@nixpkgs.nixlore.dev>
References: <80038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80038#issuecomment-717138937
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Not sure I follow. https://invent.kde.org/plasma/plasma-workspace/-/merge_requests/160 was merged into `plasma-workspace` master one month before we backported it during #99582.

That patch does not fix the problem when backported to Plasma 5.18 (the version in NixOS 20.09). In fact, that patch isn't even against the correct _component_ of Plasma to fix the problem.
