From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iana-etc: 2.30 -> 20170321
Date: Sun, 19 Mar 2017 10:26:52 +0000
Message-ID: <23621.c287607070@nixpkgs.nixlore.dev>
In-Reply-To: <23621@nixpkgs.nixlore.dev>
References: <23621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23621#issuecomment-287607070
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b if you download the tarballs, there is no python included just the processed files. I used python because xml cannot be parsed reliable with awk and it also seems that it skipped some lines:

```
$ wc -l /nix/store/b52ycacfij4y5grcda5vqzz09g60g8m1-iana-etc-20170307/etc/services
11358 /nix/store/b52ycacfij4y5grcda5vqzz09g60g8m1-iana-etc-20170307/etc/services
```

```
$ wc -l services                                                                  
11546 services
```
