From: "redfish64" <redfish64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: HDMI output fails after suspend/hibernate using bumblebee and intel-virtual-output
Date: Mon, 09 Jul 2018 13:01:02 +0000
Message-ID: <43217.c403470446@nixpkgs.nixlore.dev>
In-Reply-To: <43217@nixpkgs.nixlore.dev>
References: <43217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43217#issuecomment-403470446
X-GitHub-Login: redfish64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a workaround, in case this is affecting anyone else. When you want to wake up the machine, start it, shut it down at the grub menu by pressing the power button, and restart it. Then HDMI output will function correctly again.
