From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Sun, 17 Nov 2019 11:54:08 +0000
Message-ID: <73504.c554738144@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-554738144
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let's make timezone mandatory if DHCPServer is enabled? Does that make sense?

I can see how that workaround works, and think it's a good solution.

I don't think timezone should be mandatory once systemd-networkd 244 has been released, however, since it's unnecessary. Is there a way we/maintainers can be reminded to remove this constraint once systemd-networkd 244 is released and in `master`?
