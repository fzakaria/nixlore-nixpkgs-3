From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Switch to systemd-networkd
Date: Tue, 31 Dec 2019 03:08:27 +0000
Message-ID: <10001.c569854475@nixpkgs.nixlore.dev>
In-Reply-To: <10001@nixpkgs.nixlore.dev>
References: <10001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10001#issuecomment-569854475
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For someone that wants to use networkd now, what is the best guide/resource to follow?

I've tried 
```nix
networking = {
  useDHCP = false;
  useNetworkd = true;
};
```
 and it doesn't work.
