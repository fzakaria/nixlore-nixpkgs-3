From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform: 0.9.1 -> 0.9.2
Date: Mon, 03 Apr 2017 15:18:53 +0000
Message-ID: <24505.c291175517@nixpkgs.nixlore.dev>
In-Reply-To: <24505@nixpkgs.nixlore.dev>
References: <24505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24505#issuecomment-291175517
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://cache.nixos.org/log/am62rb1gf9w70xnk82vl9j11xhl0qjip-terraform-0.9.2.drv

A failure I'd expect, due to sandboxing:
```
		* data.dns_cname_record_set.foo: data.dns_cname_record_set.foo: error looking up CNAME records for "www.hashicorp.com": lookup www.hashicorp.com on [::1]:53: read udp [::1]:39299->[::1]:53: read: connection refused
```
