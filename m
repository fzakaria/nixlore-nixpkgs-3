From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos networking module: resolvconf + dnsmasq
Date: Mon, 21 Sep 2015 21:45:01 +0000
Message-ID: <9683.c142118700@nixpkgs.nixlore.dev>
In-Reply-To: <9683@nixpkgs.nixlore.dev>
References: <9683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9683#issuecomment-142118700
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your feedback and efforts so far! I've removed the default values from the PR and introduced a simple hook into `resolvconf.conf` instead. Would that be OK?
