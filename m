From: "kcomplexes" <kcomplexes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 branch wifi failure (regression)
Date: Wed, 17 Feb 2016 07:29:08 +0000
Message-ID: <12361.c185073650@nixpkgs.nixlore.dev>
In-Reply-To: <12361@nixpkgs.nixlore.dev>
References: <12361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12361#issuecomment-185073650
X-GitHub-Login: kcomplexes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

edit:
I managed to install over a wired connection, and as above, using the 4.1 kernel resolved the wifi issue.

Thanks All.

---

I may be having a similar problem while trying to connect to wireless using 15.09 from live USB.
Thinkpad t450
lspci --nn | grep Wireless shows:
`03:00.0 Network Controller [0280]: Intel Corporation Wireless 7265 (rev 59)
Subsystem: Intel Corporation Dual Band Wireless-AC 7265
Kernel Drive in use: iwlwifi`

yet wpa_supplicant and nmcli fail to recognise any wireless interfaces. Likewise, iwconfig reports only enp0s25, wwp0s20u4 and lo - All with "no wireless extensions"

How may I avoid this problem while trying to install nixos?~~
