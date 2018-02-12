From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enabling TCP stream to PulseAudio does not configure the firewall
Date: Mon, 12 Feb 2018 08:48:18 +0000
Message-ID: <34852.c364859977@nixpkgs.nixlore.dev>
In-Reply-To: <34852@nixpkgs.nixlore.dev>
References: <34852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34852#issuecomment-364859977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could add an [`openFirewall`](https://nixos.org/nixos/options.html#openfirewall) option to open the port if tcp is enabled, so the user doesn't have to bother with the exact port number and firewall option.
