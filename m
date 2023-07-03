From: "ElectricRCAircraftGuy" <ElectricRCAircraftGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intel i915: *ERROR* failed to enable link training
Date: Mon, 03 Jul 2023 16:14:34 +0000
Message-ID: <36392.c1618811099@nixpkgs.nixlore.dev>
In-Reply-To: <36392@nixpkgs.nixlore.dev>
References: <36392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36392#issuecomment-1618811099
X-GitHub-Login: ElectricRCAircraftGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a result of the USB-C monitor issue which I was also experiencing, I wrote bullet 5 on my website article here: [Common ways to fix video driver (and related) issues in Linux Ubuntu](https://gabrielstaples.com/common-ways-to-fix-linux-video-driver-issues/#gsc.tab=0). 

I think it's related to the fact that USB-C to USB-C cables can provide power from your monitor to your computer at the same time as they laptop provides video signal through the same cable from your computer to your monitor. This can be disabled by using a USB-C to DP cable, or in the BIOS. 

Here is bullet 5 from my website:

> 1. **Use a USB-C to DP (Display Port) [best], or USB-C to HDMI [ok] video cable**, rather than a USB-C to USB-C cable to your monitor.
>     
>     USB-C to USB-C video/monitor cables may be trying to provide power into your laptop (to charge your laptop) at the same time as they are providing a video signal out of your laptop, to the monitor. This new double-feature seems to have problems on other OSs (like Windows) too, not just on Linux. So, disabling this "charge while displaying" type feature can help. 
> 
>     There are frequently two ways to disable it: 
> 
>     1. Via a setting in the BIOS, or 
>     1. By using a cable that doesn't support charging at the same time. Ex: a USB-C to DP (Display Port) or USB-C to HDMI cable. 
>         1. Of those two types of cables, I'd choose USB-C to DP if given the option, because the older versions of HDMI cannot support 4k signals at 60 Hz, but DP can. See my answer here: [Ask Ubuntu: No 60Hz Refresh Rate option on my 32" 4k external monitor in Ubuntu 20.04](https://askubuntu.com/a/1274313/327339).
