From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Sat, 07 Sep 2019 10:47:08 +0000
Message-ID: <65069.c529096378@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-529096378
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I try the updated code, it is not working yet

The captstatusui now read

```
Message: Communication Error
Check the following:
- Is printer turned on?
- Is the cable properly connected?
```

```
[jane@nixos:~/test]$ lsusb | grep LBP
Bus 001 Device 006: ID 04a9:26da Canon, Inc. LBP3010B printer

[jane@nixos:~/test]$ ls -l /dev/usb/lbp3050 
lrwxrwxrwx 1 root root 18 Sep  7 18:00 /dev/usb/lbp3050 -> ../bus/usb/001/006
```
Update logs collection is on the same previous gist
https://gist.github.com/wizzup/ae200415454789279da25812777d366a

Please let me know if I did anything wrong or not including any information.
Also, If you can't clone the gist, I can setup a repo for logging and test scripts.
