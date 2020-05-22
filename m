From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Fri, 22 May 2020 07:53:08 +0000
Message-ID: <88384.c632552551@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-632552551
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is because most Python stuff is built against all available versions. We need those packages, that specifically request python2 or have sth. like `!py3k`. Some sort of difference of sets.
