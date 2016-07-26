From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Tue, 26 Jul 2016 19:09:32 +0000
Message-ID: <17170.c235372894@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-235372894
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could do that by removing `"--enable-sixel-graphics"` from the configureFlags in xterm.
