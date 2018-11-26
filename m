From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add the tychus application
Date: Mon, 26 Nov 2018 02:47:01 +0000
Message-ID: <51047.c441503322@nixpkgs.nixlore.dev>
In-Reply-To: <51047@nixpkgs.nixlore.dev>
References: <51047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51047#issuecomment-441503322
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  Fails with ... though

I locally built with sandbox enabled on `x86_64-linux` and it works perfectly fine, but I don't know the darwin build environment well enough to tell if that's a problem.

Sandbox failures mostly happen when the actual build implicitly depends on your setup. The sandbox ensures a pure-as-possible environment (using `chroot`). But as I said, I don't know if that applies to Darwin and I don't know how to fix the issue you described above :)
