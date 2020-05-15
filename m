From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Fri, 15 May 2020 16:17:21 +0000
Message-ID: <80960.c629350799@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-629350799
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hexop thanks for the suggestion.

I have the following now:
```
boot.kernelPackages = pkgs.linuxPackagesFor pkgs.linux_latest;
hardware.firmware = [ pkgs.alsa-firmware ];
```

Still no mic, though :disappointed:
