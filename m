From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [ATI] X11 broken: display sleeps and won't wake
Date: Fri, 12 Dec 2014 18:35:26 +0000
Message-ID: <5101.c66814351@nixpkgs.nixlore.dev>
In-Reply-To: <5101@nixpkgs.nixlore.dev>
References: <5101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5101#issuecomment-66814351
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, after `hardware.enableAllFirmware = true;` that error is gone and laptop boots normally with intel GPU, but if i try to switch to ati `echo ON > /sys/kernel/debug/vgaswitcheroo/switch` nothing happens, any idea?
