From: "teh" <teh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Gitlab and provide a NixOS module to host it
Date: Wed, 15 Oct 2014 19:44:07 +0000
Message-ID: <2745.c59263961@nixpkgs.nixlore.dev>
In-Reply-To: <2745@nixpkgs.nixlore.dev>
References: <2745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2745#issuecomment-59263961
X-GitHub-Login: teh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I had a look at how to do this but I'm super new to nixos. GitLab requires redis and postgres running and that may conflict with already running instances. I can think of several options
1. use a container
2. run redis/postgres on different port
3. re-use potentially existing redis / postgres instances

Has anyone any thoughts on the best way to do this?
