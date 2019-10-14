From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: 1.20.2 -> 1.20.4
Date: Mon, 14 Oct 2019 23:56:14 +0000
Message-ID: <71011.c541978267@nixpkgs.nixlore.dev>
In-Reply-To: <71011@nixpkgs.nixlore.dev>
References: <71011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71011#issuecomment-541978267
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also seeing the following in the logs:

```
install -c -m 4550 pppoatm.so /nix/store/xmf935w4d8rchcq392bcb8ya82hr2xqa-ppp-2.4.7/lib/pppd/2.4.7
install: cannot change permissions of '/nix/store/xmf935w4d8rchcq392bcb8ya82hr2xqa-ppp-2.4.7/lib/pppd/2.4.7/pppoatm.so': Operation not permitted
make[2]: *** [Makefile:40: install] Error 1
```


Edit: it appears to be ignored, even though `(ignored)` is not printed for some reason.
