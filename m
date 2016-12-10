From: "ari-becker" <ari-becker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (DBus permission issue)
Date: Sat, 10 Dec 2016 07:06:22 +0000
Message-ID: <20864.c266184172@nixpkgs.nixlore.dev>
In-Reply-To: <20864@nixpkgs.nixlore.dev>
References: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864#issuecomment-266184172
X-GitHub-Login: ari-becker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just downloaded NixOS to try it out and suffering from the same problem on a clean build. It's particularly annoying (as a new user) because `gnome3` pulls in `gnome-bluetooth` which pulls in `bluez` and attempts to start it, even if `hardware.bluetooth.enable` is left on its default of `false`.
