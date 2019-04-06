From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Sat, 06 Apr 2019 03:21:35 +0000
Message-ID: <58989.c480470111@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#issuecomment-480470111
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhokue 
In that trace the execve returns ENOENT which stands for

> The file filename or a script or ELF interpreter does not exist, or a shared library needed for file or interpreter cannot be found.

So what happens? Does "which" get garbage collected? Or is it sandboxing?
