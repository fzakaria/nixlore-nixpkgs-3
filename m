From: "mightyiam" <mightyiam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of grub timeout
Date: Sun, 04 May 2025 16:11:39 +0000
Message-ID: <2776.c2849295311@nixpkgs.nixlore.dev>
In-Reply-To: <2776@nixpkgs.nixlore.dev>
References: <2776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2776#issuecomment-2849295311
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[This](https://github.com/mightyiam/infra/commit/8473a1a9d1528759ce10c7377df0949b316debfd) is pretty much all it takes, but note that this does not cause GRUB to never show its ugly face during boot. I don't think that's supported by current options. At least not when EFI support is enabled (didn't try otherwise).
