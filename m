From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Drop libnm-gtk
Date: Thu, 13 Sep 2018 01:39:52 +0000
Message-ID: <45707.c420854219@nixpkgs.nixlore.dev>
In-Reply-To: <45707@nixpkgs.nixlore.dev>
References: <45707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45707#issuecomment-420854219
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just updated from 083220867c7 to ca2ba44cab4 and my `vpnc`-based vpn stopped working.  The error was: `Error: Connection activation failed: The VPN service 'org.freedesktop.NetworkManager.vpnc' was not installed.`

I reverted this merge and also 9efc9b5d9154e05767485dc4707e360bf0633eee, and it went back to working.
