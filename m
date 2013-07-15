From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm updates
Date: Mon, 15 Jul 2013 09:04:40 +0000
Message-ID: <574.c20958398@nixpkgs.nixlore.dev>
In-Reply-To: <574@nixpkgs.nixlore.dev>
References: <574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574#issuecomment-20958398
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not mergeable yet. I fixed the problem with overwriting store paths.

However, some versions do an infinite X restart cycle, which I was unable to break without reboot (because X gets focus too often to do anything with terminal). Notably, the newest stable version do this. And the icons don't show yet, but that's minor. Soon I might choose some version combination that doesn't do this, it should be better than what's currently in master.
