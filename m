From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cling: init at 0.7.0
Date: Fri, 19 Jul 2019 11:36:00 +0000
Message-ID: <64319.c513196814@nixpkgs.nixlore.dev>
In-Reply-To: <64319@nixpkgs.nixlore.dev>
References: <64319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64319#issuecomment-513196814
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a little nervous about linking libraries over to cling in an ad-hoc way, since we might miss one that's only `dlopen`-ed in unusual circumstances. But if we think it's safe then cool!

I don't see a problem here.
