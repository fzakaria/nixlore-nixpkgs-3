From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Something between 125ffff..d458029 broke xterm
Date: Sun, 24 Jul 2016 18:20:56 +0000
Message-ID: <17170.c234793012@nixpkgs.nixlore.dev>
In-Reply-To: <17170@nixpkgs.nixlore.dev>
References: <17170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17170#issuecomment-234793012
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance you could post those, I am especially interested in the time when vim/nvim does not crash on startup, but after some time, due to some action such as setting ft=mail or opening a file causes it to dump. Any way of demarcating the strace during that time in the logs would also be really good.
