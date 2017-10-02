From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: raspberrypifw binaries do not work on raspberrypi3
Date: Mon, 02 Oct 2017 22:17:49 +0000
Message-ID: <30026.c333681194@nixpkgs.nixlore.dev>
In-Reply-To: <30026@nixpkgs.nixlore.dev>
References: <30026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30026#issuecomment-333681194
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, we don't. AFAIK it's more difficult than the equivalent on x86 since there's no equivalent multilib support for that in GCC (i.e. no `gcc -m32`) so an AArch64 -> ARM cross compiler is needed, I believe.
