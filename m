From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amdgpu-pro: 16.50 -> 16.60
Date: Tue, 07 Feb 2017 02:32:30 +0000
Message-ID: <22241.c277883102@nixpkgs.nixlore.dev>
In-Reply-To: <22241@nixpkgs.nixlore.dev>
References: <22241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22241#issuecomment-277883102
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got a fix from the guy who originally did the linux-4.9 patch.  Turns out it was just a small typo.  I was ready to give up, but luckily he wasn't.

So this should now work on either 4.8 or 4.9.  Kernel rollback is gone.

@plchldr I kind of doubt this will fix your problems, but let me know if you get a chance to try it.

@vcunat Any thoughts on the abiCompat thing?
