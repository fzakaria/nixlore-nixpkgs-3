From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Start new systemd services explicitly?
Date: Mon, 27 Feb 2017 13:38:02 +0000
Message-ID: <23221.c282721650@nixpkgs.nixlore.dev>
In-Reply-To: <23221@nixpkgs.nixlore.dev>
References: <23221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23221#issuecomment-282721650
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess using `system-update.target` would allow us to configure the kernel in userdata as well, but at the cost of an extra reboot, which could get kind of slow...
