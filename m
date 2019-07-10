From: "wkral" <wkral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager overwriting /etc/resolv.conf when dns set to "unbound"
Date: Wed, 10 Jul 2019 01:01:39 +0000
Message-ID: <61645.c509865868@nixpkgs.nixlore.dev>
In-Reply-To: <61645@nixpkgs.nixlore.dev>
References: <61645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61645#issuecomment-509865868
X-GitHub-Login: wkral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is fixed by 80acb28 as well, tried reproducing after upgrading to `19.09pre184855.beff2f8d75e (Loris)` and my `resolv.conf` doesn't change after connecting to wifi network.

Closing.
