From: "nathanielbaxter" <nathanielbaxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia: Bump beta driver to 361.18
Date: Fri, 11 Mar 2016 04:13:12 +0000
Message-ID: <12719.c195170738@nixpkgs.nixlore.dev>
In-Reply-To: <12719@nixpkgs.nixlore.dev>
References: <12719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12719#issuecomment-195170738
X-GitHub-Login: nathanielbaxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another segfaulting app is mplayer. While I think it's likely that the issue is with libEGL (which is a binary provided by nvidia in this driver) I have little understanding of the internals of OpenGL. [This topic on the nvidia forums](https://devtalk.nvidia.com/default/topic/883983/?comment=4811905) could be the same issue, although I had the same issue with running nixos vlc versions going back to 2.1.5 (I should really gc at some point :-) ).

I'll have a closer look and submit more information to nvidia at some point, unless someone beats me to it. Going to have to revert this locally for now.
