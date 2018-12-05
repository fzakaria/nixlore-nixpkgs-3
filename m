From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2ban is not adding iptables rules
Date: Wed, 05 Dec 2018 23:02:37 +0000
Message-ID: <51584.c444684999@nixpkgs.nixlore.dev>
In-Reply-To: <51584@nixpkgs.nixlore.dev>
References: <51584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51584#issuecomment-444684999
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The chain is created the first time an IP address is actually blocked.
