From: "LANopop" <LANopop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Thu, 09 Feb 2023 07:48:51 +0000
Message-ID: <36392.c1423769040@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1423769040
X-GitHub-Login: LANopop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue for me
```
Laptop: XPS 15 9520
OS: Ubuntu 22.10
Kernel: 5.19.0-23-generic
Nvidia driver: 525.78.01
```

my machine almost always does not come out of sleep and usb c connection to the monitor is not always working

error messages i see are

```
i915 0000:00:02.0: [drm] *ERROR* [ENCODER:271:DDI TC2/PHY TC2][DPRX] Failed to enable link training
i915 0000:00:02.0: [drm] *ERROR* failed to allocate vcpi
```

and 

`i915 0000:00:02.0: [drm] *ERROR* Got unknown reply 0x00 (GET_MSG_TRANSACTION_VERSION)`
