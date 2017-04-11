From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn/networkmanager: OpenVPN cipher lookup failed
Date: Tue, 11 Apr 2017 02:36:10 +0000
Message-ID: <24808.c293133018@nixpkgs.nixlore.dev>
In-Reply-To: <24808@nixpkgs.nixlore.dev>
References: <24808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24808#issuecomment-293133018
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

temporary workaround: use `nmcli connection edit <name>` to manually edit the vpn.data property and add `cipher = <whatever>` to it
