From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Atom plugin cannot find shared libraries
Date: Fri, 02 Oct 2015 14:27:21 +0000
Message-ID: <10172.c145037212@nixpkgs.nixlore.dev>
In-Reply-To: <10172@nixpkgs.nixlore.dev>
References: <10172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10172#issuecomment-145037212
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar I thought libgtk-x11 was actually part of the gtk package, which is why the error was surprising to me.

I wonder whether atom somehow alters the environment for some of its subprocesses.
