From: "toraritte" <toraritte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: incorrect hostname --fqdn
Date: Mon, 29 Apr 2019 22:34:44 +0000
Message-ID: <10183.c487767540@nixpkgs.nixlore.dev>
In-Reply-To: <10183@nixpkgs.nixlore.dev>
References: <10183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10183#issuecomment-487767540
X-GitHub-Login: toraritte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alyssais Is your setup public on github? 

I tried to remove `myhostname` using the NixOS option `system.nssHosts`, but it is an additive operation only. Or did you just replace the read-only `nsswitch.conf` with the right options?

I was looking at the [systemd-resolved options](https://nixos.org/nixos/options.html#services.resolved) as well, but couldn't get it to work. Even a pointer to a post would help.
