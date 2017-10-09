From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/config/timezone: Disallow spaces
Date: Mon, 09 Oct 2017 20:15:30 +0000
Message-ID: <30258.c335273387@nixpkgs.nixlore.dev>
In-Reply-To: <30258@nixpkgs.nixlore.dev>
References: <30258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30258#issuecomment-335273387
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, I forgot to link issue #20115.

We also just had a user in #nixos who had nixos-install fail in an even wonkier fashion

    [...]
    setting up /etc...
    /etc/resolvconf.conf: line 5: hopopt: command not found
    /etc/resolvconf.conf: line 6: icmp: command not found
    /etc/resolvconf.conf: line 7: igmp: command not found
    /etc/resolvconf.conf: line 8: ggp: command not found
    /etc/resolvconf.conf: line 9: ipv4: command not found
    /etc/resolvconf.conf: line 10: st: command not found
    /etc/resolvconf.conf: line 11: tcp: command not found
    /etc/resolvconf.conf: line 12: cbt: command not found`
    [... etc.]
