From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] DNSChain: fix broken package and improve service
Date: Wed, 25 Jan 2017 01:59:29 +0000
Message-ID: <22041.c274998132@nixpkgs.nixlore.dev>
In-Reply-To: <22041@nixpkgs.nixlore.dev>
References: <22041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22041#issuecomment-274998132
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is an error building this:

```
output path ‘/nix/store/h7nj6knqxjvm401khn3mixzvjjdyraxd-native-dns-packet-307e77a’ has r:sha256 hash ‘0n03ll48g0w70xnxix0yc87nj7f765jkmhg5px92wr9a7fxsgapq’ when ‘0f87bfcwlqn3c7av3c6wl8dyvgnf0dzfdhrlrdmyi3pbdn827c1s’ was expected
```
