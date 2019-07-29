From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] podman: 1.3.2 -> 1.4.4
Date: Mon, 29 Jul 2019 07:54:03 +0000
Message-ID: <63658.c515885885@nixpkgs.nixlore.dev>
In-Reply-To: <63658@nixpkgs.nixlore.dev>
References: <63658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63658#issuecomment-515885885
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Get an error when running it without any arguments
> 
> ```
> Error: could not get runtime: could not find a working conmon binary (configured options: [/usr/libexec/podman/conmon /usr/local/lib/podman/conmon /usr/bin/conmon /usr/sbin/conmon /usr/local/bin/conmon /usr/local/sbin/conmon]): invalid argument
> ```
> 
> This conf doesn't look nixos friendly
> 
> * https://github.com/containers/libpod/blob/a22a32a0a5507811168e0251a92122cf3e74ef51/libpod.conf#L8
> 
> Should this be something we're concerned with?

Not right now, since I always have to provide my own config to get things working on nixos. I will follow up on  this topic and will add the current system path there, but I think this is not the only problematic configuration option...
