From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxHeaders: Document upgrade policy
Date: Mon, 27 Apr 2020 17:28:37 +0000
Message-ID: <86084.c620125385@nixpkgs.nixlore.dev>
In-Reply-To: <86084@nixpkgs.nixlore.dev>
References: <86084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86084#issuecomment-620125385
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this is to ensure a minimum guarantee on the kernel ABI for userspace.

When I was using void linux on kernel 4.~17 the headers package was still 4.4
