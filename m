From: "bast" <bast@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bluetooth not working (DBus permission issue)
Date: Tue, 17 Jan 2017 12:06:31 +0000
Message-ID: <20864.c273121934@nixpkgs.nixlore.dev>
In-Reply-To: <20864@nixpkgs.nixlore.dev>
References: <20864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20864#issuecomment-273121934
X-GitHub-Login: bast
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I should have given more context: I was interested in installing gnome3 (and not in Bluetooth support) which failed with the error on top of this thread. Then I added the user to "lp", still same or similar error (don't have that screen anymore), then finally I set `hardware.bluetooth.enable = false` and then my gnome3 installation ran smoothly.
