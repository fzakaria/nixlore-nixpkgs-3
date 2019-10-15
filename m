From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: utsushi fails to scan with ES-60W
Date: Tue, 15 Oct 2019 07:53:04 +0000
Message-ID: <71070.c542087020@nixpkgs.nixlore.dev>
In-Reply-To: <71070@nixpkgs.nixlore.dev>
References: <71070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71070#issuecomment-542087020
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
device `utsushi:esci:usb:/sys/devices/pci0000:00/0000:00:14.0/usb1/1-3/1-3:1.0' is a EPSON Epson_ES-60W 
device `v4l:/dev/video0' is a Noname BisonCam, NB Pro: BisonCam, NB  virtual device
```
+ [x] correct permissions on scanner
+ [x] udev for scanner loaded
+ [x] utsushi backend loaded
+ [x] utsushi recognises scanner

To this point, I'm desperate. I'm not sure what could cause this problem. Maybe an upstream regression introduced with the update from 57 to 59.2, but I don't want to point at others :laughing: . Does utsushi output anything on the console? 
What about `utsushi-scan-cli` from utsushis libexec directory?
