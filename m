From: "ljdwigney" <ljdwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running a command with sudo after sshing into any user causes the ssh session to hang
Date: Fri, 25 Oct 2019 22:30:51 +0000
Message-ID: <70418.c546533823@nixpkgs.nixlore.dev>
In-Reply-To: <70418@nixpkgs.nixlore.dev>
References: <70418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70418#issuecomment-546533823
X-GitHub-Login: ljdwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I can now use Termite to ssh and it all works almost fine (Backspacing doesn't work). I can run vim, sudo commands and reattach. But the moment I try with xfce terminal or gnome terminal the above issue still occurs. Maybe it is a client issue? But it works with the local Nixos gnome terminal sshing into itself....
