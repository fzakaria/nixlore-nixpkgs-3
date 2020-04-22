From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcsx2: unstable-2020-01-05 -> 1.6.0-rc
Date: Wed, 22 Apr 2020 09:22:18 +0000
Message-ID: <85679.c617661141@nixpkgs.nixlore.dev>
In-Reply-To: <85679@nixpkgs.nixlore.dev>
References: <85679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85679#issuecomment-617661141
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have just built and started up the current version of PCSX2 and it does work for me. Make sure to close the log window, the UI is very unresponsive when it is open (same with previous versions). It does also fully honor my GTK theme, maybe you have only set one for GTK3 but not GTK2?

Does 1.4 solve your problems? I would also be in favor of switching to 1.6.0-rc instead of the downgrade, as the upgrade was done to come by other problems.
