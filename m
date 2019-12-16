From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.networking: Port tests to python
Date: Mon, 16 Dec 2019 00:07:22 +0000
Message-ID: <75721.c565861842@nixpkgs.nixlore.dev>
In-Reply-To: <75721@nixpkgs.nixlore.dev>
References: <75721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75721#issuecomment-565861842
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the issue:
```
machine# [    5.747061] systemd-networkd[525]: /etc/systemd/network/40-tap0.network:27: Invalid Gateway='', ignoring assignment: Invalid argument
machine# [    5.754528] systemd-networkd[525]: /etc/systemd/network/40-tun0.network:27: Invalid Gateway='', ignoring assignment: Invalid argument

```
