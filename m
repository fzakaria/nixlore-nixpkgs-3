From: "wadells" <wadells@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Failed to open module module-x11-publish.so: module-x11-publish.so: cannot open shared object file: No such file or directory
Date: Sun, 27 Dec 2015 04:01:10 +0000
Message-ID: <11970.c167377924@nixpkgs.nixlore.dev>
In-Reply-To: <11970@nixpkgs.nixlore.dev>
References: <11970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11970#issuecomment-167377924
X-GitHub-Login: wadells
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is some in depth discussion of a similar problem that is good for framing the issue/context here:

https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=593746

I don't believe the debian discussion addresses the exact issue under NixOS, but reading through it helped me understand the landscape surrounding these error messages.
