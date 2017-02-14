From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard: 0.0.20170213 -> 0.0.20170214
Date: Tue, 14 Feb 2017 12:09:51 +0000
Message-ID: <22786.c279691155@nixpkgs.nixlore.dev>
In-Reply-To: <22786@nixpkgs.nixlore.dev>
References: <22786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22786#issuecomment-279691155
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @grahamc  -- thanks for explaining that process to me; I didn't realize that's how NixOS works. If that's the case, then it's absolutely essential to be doing backports. Given the developmental nature of WireGuard, nearly every snapshot contains something fairly important.

Fortunately, I do make hand-written release notes for every snapshot, which are sent as [ANNOUNCE] emails on the mailing list. I'll list all of them after 20160808 here for your convenience. Then, for future bump pull requests, I'll include a reference to the release notes, so that you can backport into stable.

---
https://lists.zx2c4.com/pipermail/wireguard/2016-October/000420.html
https://lists.zx2c4.com/pipermail/wireguard/2016-October/000448.html
https://lists.zx2c4.com/pipermail/wireguard/2016-October/000466.html
https://lists.zx2c4.com/pipermail/wireguard/2016-November/000482.html
https://lists.zx2c4.com/pipermail/wireguard/2016-November/000484.html
https://lists.zx2c4.com/pipermail/wireguard/2016-November/000494.html
https://lists.zx2c4.com/pipermail/wireguard/2016-November/000539.html
https://lists.zx2c4.com/pipermail/wireguard/2016-November/000665.html
https://lists.zx2c4.com/pipermail/wireguard/2016-December/000743.html
https://lists.zx2c4.com/pipermail/wireguard/2016-December/000780.html
https://lists.zx2c4.com/pipermail/wireguard/2016-December/000786.html
https://lists.zx2c4.com/pipermail/wireguard/2016-December/000825.html
https://lists.zx2c4.com/pipermail/wireguard/2016-December/000852.html
https://lists.zx2c4.com/pipermail/wireguard/2017-January/000894.html
https://lists.zx2c4.com/pipermail/wireguard/2017-January/000952.html
https://lists.zx2c4.com/pipermail/wireguard/2017-February/001011.html
https://lists.zx2c4.com/pipermail/wireguard/2017-February/001014.html
