From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 27 Aug 2020 18:53:49 +0000
Message-ID: <58962.c682130376@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-682130376
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed removing the file works.

Now I get this error message: 
```
Could not launch the desired terminal ["/usr/bin/xterm"], please check that it exists and you have proper permissions.
```
Also CTRL+B import breakpoints opens a window which is never drawn.
