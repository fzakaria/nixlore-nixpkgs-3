From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: virt-manager display not working
Date: Sat, 12 Dec 2015 19:23:54 +0000
Message-ID: <11643.c164177325@nixpkgs.nixlore.dev>
In-Reply-To: <11643@nixpkgs.nixlore.dev>
References: <11643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11643#issuecomment-164177325
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is [a bug](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=800798) in pygobject and the version we have is really old. It got updated a few days ago, but it apparently hasn't arrived in unstable yet.
