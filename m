From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virtualbox 5.0 breaks /dev/vboxusb permissions
Date: Fri, 11 Sep 2015 20:20:19 +0000
Message-ID: <9736.c139653151@nixpkgs.nixlore.dev>
In-Reply-To: <9736@nixpkgs.nixlore.dev>
References: <9736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9736#issuecomment-139653151
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is not much of an error message but as i said: **VBoxManage list usbhost** as root returns a device while as normal user it won't.

if i find the time, in a few days, i will debug this futher. sorry i can't help more than to report this finding right now!
