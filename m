From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq error: cannot open or create lease file
Date: Tue, 15 Dec 2015 07:27:33 +0000
Message-ID: <11718.c164670607@nixpkgs.nixlore.dev>
In-Reply-To: <11718@nixpkgs.nixlore.dev>
References: <11718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11718#issuecomment-164670607
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah, thank you! I actually read that issue already, but I missed that ISC dhcpd isn't affected but dnsmasq is. I have a fix for this issue, but that won't be of much use until #10101 is fixed.
