From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Proposal: Change the default display manager
Date: Sat, 30 Jan 2016 10:31:57 +0000
Message-ID: <12516.c177142081@nixpkgs.nixlore.dev>
In-Reply-To: <12516@nixpkgs.nixlore.dev>
References: <12516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12516#issuecomment-177142081
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra @tony Sorry for not being clear with this one, the main issue here is that slim is a **dead** project with a **dead** documentation.
The issues slim has with systemd will **never** be solved. Any issue that will ever be found from now or that has been found since 2013 will **never** be officially documented or addressed as there is no issue tracker or no documentation.
Do we want to use a dead project as a default is the main concern of this issue.
People aware of that should use slim at their own risk, but what about people that are not?
Even archlinux [advise to not use slim](https://wiki.archlinux.org/index.php/SLiM).
