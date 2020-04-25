From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Host lookup fails when using wins nss plugin.
Date: Sat, 25 Apr 2020 10:52:10 +0000
Message-ID: <43607.c619360337@nixpkgs.nixlore.dev>
In-Reply-To: <43607@nixpkgs.nixlore.dev>
References: <43607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43607#issuecomment-619360337
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So to give you some background: @ajs124 and I disable nscd by default because we don't think we need it on all systems.
I enabled the service on the Samba DC so winbindd works (or at least it should which it does not). Today, I rebooted the server and suddenly, it works. Is it possible that for some reason toggling nscd requires a reboot (ie a restart of all processes)?

@xastor Can you try a reboot?
