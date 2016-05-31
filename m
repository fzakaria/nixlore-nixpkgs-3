From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnulib is broken on darwin
Date: Tue, 31 May 2016 12:08:08 +0000
Message-ID: <15849.c222669484@nixpkgs.nixlore.dev>
In-Reply-To: <15849@nixpkgs.nixlore.dev>
References: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849#issuecomment-222669484
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I was going to do `isLinux` because it looks like gnulib assumes glibc, which is unlikely to work on anything but linux. I imagine we're only seeing pain from darwin users because there are more of us than cygwin/bsd?

I'm attaching a comment to the alias so I'm hoping it won't last for long, but until we can sort out the actual gnulib issue, it seems safer to assume only linux works.
