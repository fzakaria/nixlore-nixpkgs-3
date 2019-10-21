From: "dminuoso" <dminuoso@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fail2ban is not adding iptables rules
Date: Mon, 21 Oct 2019 15:30:32 +0000
Message-ID: <51584.c544569631@nixpkgs.nixlore.dev>
In-Reply-To: <51584@nixpkgs.nixlore.dev>
References: <51584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51584#issuecomment-544569631
X-GitHub-Login: dminuoso
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce a working fail2ban with this. The logs suggest IPs get banned (using iptables-multiport banaction), but nothing gets added to iptables.
