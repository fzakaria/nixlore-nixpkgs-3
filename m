From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document conventions around environment.systemPackages
Date: Sat, 23 Jan 2016 22:28:11 +0000
Message-ID: <12575.c174227233@nixpkgs.nixlore.dev>
In-Reply-To: <12575@nixpkgs.nixlore.dev>
References: <12575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12575#issuecomment-174227233
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some services probably need some interaction with users to be usable, having to add `pkgs.lxc` to systemPackages by hand is an unnecessary bloat as to use lxc containers you will always want to enable the module and then also have the commands available.
