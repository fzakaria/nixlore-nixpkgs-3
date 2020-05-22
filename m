From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 84: python-2.7.18: 4 advisories
Date: Fri, 22 May 2020 06:50:07 +0000
Message-ID: <88384.c632521899@nixpkgs.nixlore.dev>
In-Reply-To: <88384@nixpkgs.nixlore.dev>
References: <88384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88384#issuecomment-632521899
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By summoning the powers of Nix it should be possible to produce a list of packages that specifically depend on python2. Of course, 20.03 hast to keep python2. But given that the EOL did nor come as a surprise (but after 20.03 was released), we have to keep it in, but can give porting fixes lower priority than making it disposable before 20.09.
