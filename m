From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tlp says bluetooth is on
Date: Mon, 09 Nov 2015 13:44:01 +0000
Message-ID: <10921.c155066346@nixpkgs.nixlore.dev>
In-Reply-To: <10921@nixpkgs.nixlore.dev>
References: <10921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10921#issuecomment-155066346
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agrees with tlp:

```
$ rfkill list
$ rfkill list
0: phy0: Wireless LAN
    Soft blocked: no
    Hard blocked: no
1: hci0: Bluetooth
    Soft blocked: no
    Hard blocked: no
```
