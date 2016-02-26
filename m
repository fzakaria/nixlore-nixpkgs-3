From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-manager: declarative config
Date: Fri, 26 Feb 2016 12:34:53 +0000
Message-ID: <12219.c189258560@nixpkgs.nixlore.dev>
In-Reply-To: <12219@nixpkgs.nixlore.dev>
References: <12219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12219#issuecomment-189258560
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://wiki.debian.org/WiFi/HowToUse#WPA-PSK_and_WPA2-PSK you can just use the encrypted output of `wpa_passphrase`. If you could try that out and add something to the config/example, I think this should be pretty good.
If I have some time, I can give this a try as well.
