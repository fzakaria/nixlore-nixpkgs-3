From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Shutdown hangs forever
Date: Thu, 29 May 2014 06:43:12 +0000
Message-ID: <2780.c44499334@nixpkgs.nixlore.dev>
In-Reply-To: <2780@nixpkgs.nixlore.dev>
References: <2780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2780#issuecomment-44499334
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it's systemd, which is init. So either there is a bug in systemd or you need to wait longer for it to retry. 
With SysRq you might be able to see which processes are still running but I don't know if that is enabled on nixos.
