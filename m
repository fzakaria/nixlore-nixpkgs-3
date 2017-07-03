From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: cache.nixos.org highly unstable/unusable
Date: Mon, 03 Jul 2017 11:19:54 +0000
Message-ID: <27087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27087
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I can only download one file per 10 seconds or so, instead of the 1000s required for a full installation while doing a new installation (i.e. on a computer which has never run NixOS before). 

I either get "Cannot resolve host cache.nixos.org" or I get "Cannot connect to server" messages from curl. The network itself is fine otherwise. So, I suppose this is a question of verifying whether everything is working on your end and related to that having some kind of dashboard to see whether cache.nixos.org is working as designed (e.g. with bandwidth graphs would be nice to have). 

I am connecting via wifi, but usually wifi is fast on the network and I am not seeing any warnings in dmesg regarding the wireless chip or anything like that. 

I can download at full speed from another host on the Internet.

I am currently running from an USB stick.

This message is also not what I expect, since I don't even want to use IPv6. As I don't have an external ipv6 address. 

`IPv6: wlp2s0: IPv6 duplicate address fe80::c7e:f1c4:903c:4683 detected!` 


## Technical details
17.03.1458.057f89b934 (Gorilla)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27087
