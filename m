From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager: Error opening Spice console, SpiceClientGtk missing
Date: Sun, 09 Jun 2019 22:31:38 +0000
Message-ID: <62647.c500250784@nixpkgs.nixlore.dev>
In-Reply-To: <62647@nixpkgs.nixlore.dev>
References: <62647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62647#issuecomment-500250784
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem on NixOS master and reverting https://github.com/NixOS/nixpkgs/commit/b6ddecf2b2f4816b8d1d3a83495fca57422b5971 fixes it.

Still seeing this on master 4ef13060f40b3aabc6aa250335fbbfdfc26c5a8b after a reboot.
