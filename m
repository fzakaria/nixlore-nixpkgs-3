From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] r8168: init at 8.041.01
Date: Fri, 01 Apr 2016 21:38:04 +0000
Message-ID: <14274.c204573576@nixpkgs.nixlore.dev>
In-Reply-To: <14274@nixpkgs.nixlore.dev>
References: <14274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14274#issuecomment-204573576
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm This is the newest r8168 driver. I'm shocked it even compiled for 4.x kernels at all. r8169 (the default) is the semi broken one, and this is just a replacement for those effected. I'll see about testing the defaults for kernel 4.5. If successful, this driver will only be necessary for kernels 4.3 and lower.
