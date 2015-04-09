From: "auntieNeo" <auntieNeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Printing with hplipWithPlugin fails
Date: Thu, 09 Apr 2015 19:17:52 +0000
Message-ID: <7297.c91332304@nixpkgs.nixlore.dev>
In-Reply-To: <7297@nixpkgs.nixlore.dev>
References: <7297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7297#issuecomment-91332304
X-GitHub-Login: auntieNeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Never mind. It turns out `socket://` isn't the right protocol to use with the hplip driver. `hp-setup` determined the string I needed to use is:
```
hp:/net/HP_LaserJet_Professional_P1606dn?ip=192.168.0.17
```
I'll put instructions in the wiki later today.
