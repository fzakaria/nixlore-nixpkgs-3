From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager fails to autoconnect on login
Date: Thu, 26 Sep 2019 08:24:57 +0000
Message-ID: <69368.c535397216@nixpkgs.nixlore.dev>
In-Reply-To: <69368@nixpkgs.nixlore.dev>
References: <69368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69368#issuecomment-535397216
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also had this issue with `networkmanager` until I tried the `iwd` backend from this [pr](https://github.com/NixOS/nixpkgs/pull/68147). You may want to do this as well to work around the issue.
