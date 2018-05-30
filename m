From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban is not creating the iptables firewall chains
Date: Wed, 30 May 2018 10:53:26 +0000
Message-ID: <41246.c393118078@nixpkgs.nixlore.dev>
In-Reply-To: <41246@nixpkgs.nixlore.dev>
References: <41246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41246#issuecomment-393118078
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am observing the same problem. Could it be that the `iptables` command in `/etc/fail2ban/action.d/iptables.conf` need to be replaced by absolute paths?
