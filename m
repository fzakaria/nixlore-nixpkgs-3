From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenGL on release-13.10
Date: Mon, 07 Apr 2014 11:50:33 +0000
Message-ID: <2124.c39720904@nixpkgs.nixlore.dev>
In-Reply-To: <2124@nixpkgs.nixlore.dev>
References: <2124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2124#issuecomment-39720904
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this on recent master (09cdc6e, same machine and configuration).

@offlinehacker: perhaps your problem is a different issue, or it got fixed by that glibc-2.19 update? It's always a segfault in glibc for me; it even happened from xulrunner (killing whole X that time).
