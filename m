From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: netsurf: broken functionality
Date: Tue, 02 Jul 2019 18:23:37 +0000
Message-ID: <54506.c507792093@nixpkgs.nixlore.dev>
In-Reply-To: <54506@nixpkgs.nixlore.dev>
References: <54506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54506#issuecomment-507792093
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's because by default it uses the framebuffer. Try `netsurf.browser.override { uilib="gtk"; }`

edit: oh wait you tried it on the linux console, which _should_ support the fb. forget what I said then
