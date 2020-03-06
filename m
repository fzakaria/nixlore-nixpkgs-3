From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libvirt: 5.4.0 -> 6.1.0
Date: Fri, 06 Mar 2020 10:28:10 +0000
Message-ID: <81161.c595705000@nixpkgs.nixlore.dev>
In-Reply-To: <81161@nixpkgs.nixlore.dev>
References: <81161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81161#issuecomment-595705000
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > With 6.0.0 frezing start server.
> 
> Is it the same issue we had trying to bump `5.4.0`->`5.6.0` (#66584) ?
> You offered a fix then, does it help with `6.0.0` ?

Yes, this error.
My fix not full worked. After `nixos-rebuild switch` need manual runnig `systemctl reload br0-netdev`
