From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document conventions around environment.systemPackages
Date: Sun, 24 Jan 2016 00:12:32 +0000
Message-ID: <12575.c174236157@nixpkgs.nixlore.dev>
In-Reply-To: <12575@nixpkgs.nixlore.dev>
References: <12575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12575#issuecomment-174236157
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally yes!

I'm not really sure about this.. I kind of expect to have a working lxc including control commands when turning on `virtualisation.lxc.enable`, don't know how other people feel about this.

But there definitely are services where I adding the binaries to the environment is unnecessary, don't have one at hand at the moment which does that, but nginx were such a case.
