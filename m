From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/78] Adding setcap-wrapper functionality to Nix
Date: Thu, 26 Jan 2017 09:47:49 +0000
Message-ID: <16654.c275347373@nixpkgs.nixlore.dev>
In-Reply-To: <16654@nixpkgs.nixlore.dev>
References: <16654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16654#issuecomment-275347373
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can confirm this works, great stuff! I will do a code review over the day.

```
[root@test1:~/nixpkgs]# ping web.de
cap_setpcap in set, skipping it
raised cap_net_raw+p into the Ambient capability set
PING web.de (82.165.229.138) 56(84) bytes of data.
```
