From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zigbee2mqtt package & module
Date: Fri, 17 Jul 2020 13:14:21 +0000
Message-ID: <72320.c660100373@nixpkgs.nixlore.dev>
In-Reply-To: <72320@nixpkgs.nixlore.dev>
References: <72320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72320#issuecomment-660100373
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  thought about writing a more thorough test, but did not find the time yet.
> Qemu provides a way to set up an emulated serial device which connects to a character device on the host (usb-serial), this could be used to talk to zigbee2mqtt and emulate the missing zigbee usb device.
> There is only a small bit of information regarding this capability of Qemu in the docs: https://www.qemu.org/docs/master/system/usb.html
> But there is a small example to be found in the mail archive: https://www.redhat.com/archives/libvir-list/2013-January/msg00053.html

Yikes. IMO such a complex test should not be a blocker for this pull request.
