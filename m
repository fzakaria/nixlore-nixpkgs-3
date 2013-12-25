From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Wed, 25 Dec 2013 18:22:01 +0000
Message-ID: <1407.c31203218@nixpkgs.nixlore.dev>
In-Reply-To: <1407@nixpkgs.nixlore.dev>
References: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31203218
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Wed, Dec 25, 2013 at 3:58 PM, Bjørn Forsman notifications@github.comwrote:

> Maybe use "${pkgs.iptables}/sbin/iptables" instead of just "iptables" so
> that the services doesn't depend on iptables being in PATH?
> 
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/pull/1407#issuecomment-31200509
> .
> 
> This is just an example. There's no need using ${iptables}/sbin/iptables in
> 
> ``` services.firewall.extraCommands```.
> ```
