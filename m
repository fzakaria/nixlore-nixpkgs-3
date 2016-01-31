From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Controller unable to pair
Date: Sun, 31 Jan 2016 11:21:49 +0000
Message-ID: <10646.c177470823@nixpkgs.nixlore.dev>
In-Reply-To: <10646@nixpkgs.nixlore.dev>
References: <10646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10646#issuecomment-177470823
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, could you show `udevadm info /dev/bus/usb/BUS/DEV` for the controller with those rules enabled? Also I suppose `udevadm monitor` log would be helpful (disconnect the controller, start the monitor and plug it back).
