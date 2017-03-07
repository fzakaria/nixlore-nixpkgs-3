From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Tue, 07 Mar 2017 23:34:06 +0000
Message-ID: <23621.c284896021@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-284896021
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feedbacks and opinions are welcome before merging.

The files produced by this are also much less chatty.


Excerpt from `protocols` :
```shell
# See also protocols(5) and IANA official page :
# https://www.iana.org/assignments/protocol-numbers 
#
# Last updated: 2016-06-22

hopopt             0 HOPOPT
icmp               1 ICMP
igmp               2 IGMP
ggp                3 GGP
ipv4               4 IPv4
st                 5 ST
tcp                6 TCP
cbt                7 CBT
egp                8 EGP
igp                9 IGP
```


Excerpt from `services` :
```shell
# See also services(5) and IANA official page :
# https://www.iana.org/assignments/service-names-port-numbers 
#
# Last updated: 2017-03-03

tcpmux               1/tcp
tcpmux               1/udp
compressnet          2/tcp
compressnet          2/udp
compressnet          3/tcp
compressnet          3/udp
rje                  5/tcp
rje                  5/udp
echo                 7/tcp
echo                 7/udp
discard              9/tcp
discard              9/udp
discard              9/sctp
discard              9/dccp
systat              11/tcp
systat              11/udp
daytime             13/tcp
daytime             13/udp
qotd                17/tcp
```

The "last updated" dates are the ones from the source XML from IANA.
