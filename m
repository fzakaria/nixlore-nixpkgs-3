From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fixing ue4 package
Date: Fri, 30 Apr 2021 15:32:43 +0000
Message-ID: <17162.c830178021@nixpkgs.nixlore.dev>
In-Reply-To: <17162@nixpkgs.nixlore.dev>
References: <17162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17162#issuecomment-830178021
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yvt Awesome!

Regard the rpath: Have you tried `patchelf`ing to change just the RPATH? I think you can essentially set LD_LIBRARY_PATH permanently that way.
