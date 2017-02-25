From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sat, 25 Feb 2017 16:00:55 +0000
Message-ID: <14874.c282492979@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-282492979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW, I can ping cache.nixos.org just fine:

```
[root@nixos:~]# ping -c 3 cache.nixos.org
PING d3m36hgdyp4koz.cloudfront.net (52.84.125.172) 56(84) bytes of data.
64 bytes from server-52-84-125-172.iad16.r.cloudfront.net (52.84.125.172): icmp_seq=1 ttl=245 time=156 ms
64 bytes from server-52-84-125-172.iad16.r.cloudfront.net (52.84.125.172): icmp_seq=2 ttl=245 time=199 ms
64 bytes from server-52-84-125-172.iad16.r.cloudfront.net (52.84.125.172): icmp_seq=3 ttl=245 time=227 ms

--- d3m36hgdyp4koz.cloudfront.net ping statistics ---
3 packets transmitted, 3 received, 0% packet loss, time 2002ms
rtt min/avg/max/mdev = 156.840/194.371/227.260/28.940 ms

```
