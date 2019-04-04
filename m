From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edb: init at 1.3.0
Date: Thu, 04 Apr 2019 15:57:10 +0000
Message-ID: <58962.c479957511@nixpkgs.nixlore.dev>
In-Reply-To: <58962@nixpkgs.nixlore.dev>
References: <58962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58962#issuecomment-479957511
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying edb, I got the following error message:
```
Could not launch the desired terminal ["/usr/bin/xterm"], please check that it exists and you have proper permissions.
```
(the window still opens normally, though).
It might be nice to patch the path in the source before compiling.
