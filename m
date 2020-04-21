From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-networkd's DHCPServer does not start a DHCP server.
Date: Tue, 21 Apr 2020 14:06:28 +0000
Message-ID: <73504.c617202599@nixpkgs.nixlore.dev>
In-Reply-To: <73504@nixpkgs.nixlore.dev>
References: <73504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73504#issuecomment-617202599
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`master` no longer has this issue, so I'm closing. I will push for the test https://github.com/NixOS/nixpkgs/pull/73505 to be merged, to catch regressions. I have updated the test to no longer require the workaround described in this issue.
