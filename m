From: "AlexChalk" <AlexChalk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel Wireless 7260 not detected
Date: Sat, 19 Oct 2019 03:38:07 +0000
Message-ID: <49580.c544078844@nixpkgs.nixlore.dev>
In-Reply-To: <49580@nixpkgs.nixlore.dev>
References: <49580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49580#issuecomment-544078844
X-GitHub-Login: AlexChalk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hope it's ok to resurrect this; I'm experiencing the same issue on the same device (but running nixos 19.09). `hardware.enableRedistributableFirmware = true` and here is my output from `dmesg | grep wifi`: 

```
[    3.187234] iwlwifi 0000:03:00.0: loaded firmware version 17.3216344376.0 op_mode iwlmvm
[    3.262851] iwlwifi 0000:03:00.0: Detected Intel(R) Wireless N 7260, REV=0x144
[    3.280326] iwlwifi 0000:03:00.0: base HW address: 5c:c5:d4:d2:bd:a6
[    3.948900] iwlwifi 0000:03:00.0 wlp3s0: renamed from wlan0
```

Does anyone know what I might be missing here?
