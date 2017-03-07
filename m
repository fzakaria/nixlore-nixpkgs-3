From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wifi interface not working in Lenovo X1 Carbon
Date: Tue, 07 Mar 2017 11:29:47 +0000
Message-ID: <23534.c284696479@nixpkgs.nixlore.dev>
In-Reply-To: <23534@nixpkgs.nixlore.dev>
References: <23534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23534#issuecomment-284696479
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try comparing the versions with those used in ubuntu, particularly the firmware version
```
Mar 05 16:37:05 nixos kernel: iwlwifi 0000:03:00.0: loaded firmware version 18.168.6.1 op_mode iwldvm
```

and the kernel version (`uname -a`).
