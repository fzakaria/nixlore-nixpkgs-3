From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot/initrd regression in remote (ssh) cryptsetup of root partition in 18.09 vs 18.03
Date: Thu, 01 Nov 2018 23:18:04 +0000
Message-ID: <49578.c435218688@nixpkgs.nixlore.dev>
In-Reply-To: <49578@nixpkgs.nixlore.dev>
References: <49578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49578#issuecomment-435218688
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No specific advice here, but I think the only way to have such non-standard setups work across releases is to add a machine test. I would like to use such a setup too, but I do not have the confidence that anything complicated will continue to work across releases in NixOS (or any other distribution for that matter).

While fixing this bug might solve the immediate problem, it won't solve the same issue happening again in NixOS-20.09.
