From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] solvespace2x: init at 2.x
Date: Mon, 18 Dec 2017 04:07:14 +0000
Message-ID: <32651.c352321136@nixpkgs.nixlore.dev>
In-Reply-To: <32651@nixpkgs.nixlore.dev>
References: <32651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32651#issuecomment-352321136
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@whitequark I see that problem with gtk3 component but I <year with NixOs and have some problem with understanding of its dependencies and its debug. Take the opportunity like say that SolveSpace have most clean and logical interface of all that I've seen in 3D CAD. Ver2.3 very stable, some time reliability more important than functionality.

@orivej Oh, I must say about menu as soon as possible, surprising that no one has previously tried to use SolveSpace for its intended purpose, apparently here only pure programmers :)
YES, now solvespace/default work on last stable branch.
It make tons (solvespace:1927): dconf-WARNING **: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files, and
@whitequark it seemed to me that the NURBS crossing works worse, but I temporarily lost 2.3 and could not be sure. But it building and run in NixOS 17.09

@orivej Thanks You for concernment. Sorry if I did something wrong.
