From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage fails while building bulk-layers.drv
Date: Tue, 19 Nov 2019 08:41:01 +0000
Message-ID: <68672.c555394682@nixpkgs.nixlore.dev>
In-Reply-To: <68672@nixpkgs.nixlore.dev>
References: <68672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68672#issuecomment-555394682
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am sorry to hear that it still doesn't work! I just noticed the kernel version `Linux 4.4.0-18362-Microsoft`. Is this on Windows Subsystem for Linux? I don't have a Windows machine to test this, but I think it would be a useful data point in case someone else runs into this problem in the future.
