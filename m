From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Udisks2 xfce
Date: Tue, 30 Apr 2013 16:21:33 +0000
Message-ID: <441.c17237588@nixpkgs.nixlore.dev>
In-Reply-To: <441@nixpkgs.nixlore.dev>
References: <441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441#issuecomment-17237588
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha, well, what login manager do you use?

I only tried it with lightdm, even with this patch https://github.com/vcunat/nixpkgs/commit/d4a0ddfd0968a36c8a5138d381d1dc9ae215ca08 which is neither in x-updates yet (nor in lightdm release). It should do something with systemd support... I thought the patch didn't work as I was still getting the log message that got me to this patch, but maybe it did fix this problem.
