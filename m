From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Tue, 15 Sep 2015 07:02:31 +0000
Message-ID: <9683.c140299733@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-140299733
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wkennington Thanks for your help! How do I prevent `resolvconf` from adding search domains for private interfaces then? I've got the option of adding a domain with the `expand-hosts` option in dnsmasq, but I don't know of a way how to get rid of a domain that is included in `/etc/resolv.conf`. Does it mean I should patch `resolvconf` instead?
