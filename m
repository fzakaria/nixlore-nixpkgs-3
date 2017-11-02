From: "garry-cairns" <garry-cairns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing KDE audio dependency
Date: Thu, 02 Nov 2017 21:19:19 +0000
Message-ID: <31128.c341561397@nixpkgs.nixlore.dev>
In-Reply-To: <31128@nixpkgs.nixlore.dev>
References: <31128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31128#issuecomment-341561397
X-GitHub-Login: garry-cairns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So installing `kmix` with `nix-env -iA nixos.kdeApplications.kmix` does actually seem to have fixed this. It didn't show up after the first reboot but it's there now. I'm afraid I don't know what actually kicked it into gear but after resuming from a suspend I have:

* system settings > multimedia now detects my card;
* a working audio widget on my panel (*not* the `plasma-pa` one, which still shows the error from my original screen shot so I've just uninstalled it and rebooted again); and
* working keyboard volume up/down controls.

On that basis I'll close the issue.
