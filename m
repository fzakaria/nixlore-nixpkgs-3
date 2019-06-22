From: "smithtim" <smithtim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing: remote devices lost on reboot
Date: Sat, 22 Jun 2019 22:05:34 +0000
Message-ID: <63662.c504701639@nixpkgs.nixlore.dev>
In-Reply-To: <63662@nixpkgs.nixlore.dev>
References: <63662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63662#issuecomment-504701639
X-GitHub-Login: smithtim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That worked, thanks!

Maybe these options should default to `false`?  I did not even know about the accompanying options `services.syncthing.declarative.devices` and `services.syncthing.declarative.folders`, and had not set them.
