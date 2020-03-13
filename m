From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03][Security] bluez: 5.52 -> 5.53 for CVE-2020-0556
Date: Fri, 13 Mar 2020 20:37:08 +0000
Message-ID: <82448.c598901339@nixpkgs.nixlore.dev>
In-Reply-To: <82448@nixpkgs.nixlore.dev>
References: <82448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82448#issuecomment-598901339
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the OfBorg CI tests passing, I have also rebuilt my NixOS 20.03 laptop with bluez 5.53 and verified that my bluetooth headset is still working as expected.

```
% bluetoothctl --version
bluetoothctl: 5.53

% bluetoothctl devices
Device 38:18:4C:7D:CA:CB LE_WH-1000XM3
```
