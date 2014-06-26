From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux CVE-2014-0206
Date: Thu, 26 Jun 2014 09:45:50 +0000
Message-ID: <3090.c47206782@nixpkgs.nixlore.dev>
In-Reply-To: <3090@nixpkgs.nixlore.dev>
References: <3090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3090#issuecomment-47206782
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing 3.13 is fine - we were going to initially keep it because grsecurity was going to use it, but it looks like they've chosen the 3.14 kernel instead.
