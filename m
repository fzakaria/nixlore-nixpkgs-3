From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] facetimehd: PCIe webcam support for Macbooks
Date: Thu, 28 Jan 2016 13:28:14 +0000
Message-ID: <12038.c176185572@nixpkgs.nixlore.dev>
In-Reply-To: <12038@nixpkgs.nixlore.dev>
References: <12038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12038#issuecomment-176185572
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like github being down ruined the travis build. this builds ok with nox locally.

```
Result in /tmp/nox-review-4xy0gcje
total 36
lrwxrwxrwx 1 kranium users 71 Jan 28 19:06 result -> /nix/store/3rq6vmf3sy8fs66fksjwyk52m53sjxy0-facetimehd-git-20160127-4.4
lrwxrwxrwx 1 kranium users 73 Jan 28 19:06 result-2 -> /nix/store/kjrs3zn21kknyw94c9y35i5jwzc31ri7-facetimehd-git-20160127-4.3.4
lrwxrwxrwx 1 kranium users 73 Jan 28 19:06 result-3 -> /nix/store/6my47cwwnnk8ml2bfzp4ai9k2wwvrfar-facetimehd-git-20160127-4.3.4
lrwxrwxrwx 1 kranium users 73 Jan 28 19:06 result-4 -> /nix/store/65hlhyysdcq055dyw9z9yigj2sh7azds-facetimehd-git-20160127-4.3.4
lrwxrwxrwx 1 kranium users 74 Jan 28 19:06 result-5 -> /nix/store/k71jv4aipfai5k59pn5j35cm0cpp4vy8-facetimehd-git-20160127-4.1.15
lrwxrwxrwx 1 kranium users 75 Jan 28 19:06 result-6 -> /nix/store/imqkv6znf19bspiy7kp2w9kqf248p48f-facetimehd-git-20160127-4.4-rc8
lrwxrwxrwx 1 kranium users 71 Jan 28 19:06 result-7 -> /nix/store/3rq6vmf3sy8fs66fksjwyk52m53sjxy0-facetimehd-git-20160127-4.4
lrwxrwxrwx 1 kranium users 73 Jan 28 19:06 result-8 -> /nix/store/gqxhr66wrn6r8b6slxi3im6j7hfrqkwc-facetimehd-git-20160127-4.3.4
lrwxrwxrwx 1 kranium users 68 Jan 28 19:06 result-9 -> /nix/store/h028bhighnz007bfhna8hzhdajrq0sqb-facetimehd-firmware-1.43

real    114m6.815s
user    0m53.951s
sys 0m4.293s
```
