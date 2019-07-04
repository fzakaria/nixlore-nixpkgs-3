From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Thu, 04 Jul 2019 07:30:25 +0000
Message-ID: <64267.c508373179@nixpkgs.nixlore.dev>
In-Reply-To: <64267@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#issuecomment-508373179
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried something similar but I took a different approach.

I always did a switch and then checked if the kernel has changed, if so I did a reboot.

I'm not sure if this has some drawbacks compared to your version, but it for sure has less cases as it is just a post step after the normal switch.
