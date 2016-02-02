From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Tue, 02 Feb 2016 15:11:41 +0000
Message-ID: <12719.c178624910@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-178624910
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry for the confusion. 361.18 has both libglx.so.361.18, which is presumably the X module, but also libGLX.so.0... which from the disassembly appears to be a thin wrapper for glvnd.

The Goobuntu system I'm sitting in front of right now, actually doesn't have libGLX at all. It's also on 340, though. I'll definitely need to see this package in action on a real system. I'll probably find time for that tomorrow.
