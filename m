From: "nixy" <nixy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdeconnect: Mounting phone's filesystem relies on `sshfs`
Date: Fri, 05 Jan 2018 13:59:09 +0000
Message-ID: <33442.c355560868@nixpkgs.nixlore.dev>
In-Reply-To: <33442@nixpkgs.nixlore.dev>
References: <33442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33442#issuecomment-355560868
X-GitHub-Login: nixy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I can see the arguments for and against making this a service or module, but I don't understand why adding `sshfs` as a dependency would be a problem?

Is there some huge issue with closure size in KDE connect? Sure it isn't "essential for operation" but this still amounts to an undeclared dependency breaking a subset of functionality. Isn't this what Nix is supposed to fix?

I would like to be able to ask a friend to install software on Nix without having to explain caveats about undeclared dependencies to them...
