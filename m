From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rewrite chroot-user.rb in C/C++
Date: Sat, 01 Oct 2016 16:03:05 +0000
Message-ID: <19047.c250920237@nixpkgs.nixlore.dev>
In-Reply-To: <19047@nixpkgs.nixlore.dev>
References: <19047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19047#issuecomment-250920237
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Ah, you must be referring to this from `libcontainer`:
- [nsenter/nsexec.c](https://github.com/docker/libcontainer/blob/6aeb7e1fa51f04f1253f79fc86da4b608fcb3b59/nsenter/nsexec.c)
- [nsenter/README.md](https://github.com/docker/libcontainer/blob/6aeb7e1fa51f04f1253f79fc86da4b608fcb3b59/nsenter/README.md)

I'll need to give that a thorough reading before I understand why the runtime gets in the way (unless, perhaps, you have an explanation of why/how pthreads mucks things up).
