From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Disabling IPv6
Date: Thu, 08 Sep 2016 22:43:17 +0000
Message-ID: <13293.c245764786@nixpkgs.nixlore.dev>
In-Reply-To: <13293@nixpkgs.nixlore.dev>
References: <13293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13293#issuecomment-245764786
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Franz Pletz notifications@github.com writes:

> @tohl You can always use regular sysctls for that:
> boot.kernel.sysctl."net.ipv6.conf.eth0.disable_ipv6" = true;

great, thanks!
