From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to properly setup a shared (home) printer?
Date: Mon, 14 Mar 2016 12:26:03 +0000
Message-ID: <13901.c196289425@nixpkgs.nixlore.dev>
In-Reply-To: <13901@nixpkgs.nixlore.dev>
References: <13901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13901#issuecomment-196289425
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. I'll try these later today.

Although, listenAddresses probably has working default, because printer is found and configured probably, and avahi.publish.userServices says that it includes avahi.publish.addresses, and according to manual polkit should be enabled by default.

> See the listenAddresses option, the default is to listen on localhost. But this looks unreleated to the error message you have: unable enable to create server credentials. Maybe there is some permission issue, try enable polkit?
> 
> Also I think some more options need to be enabled for avahi, like publish.addresses.
> 
> —
> Reply to this email directly or view it on GitHub.
