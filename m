From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-Compilation: State of the union for x86_64-linux binaries on darwin
Date: Fri, 04 Aug 2017 20:29:35 +0000
Message-ID: <27934.c320346138@nixpkgs.nixlore.dev>
In-Reply-To: <27934@nixpkgs.nixlore.dev>
References: <27934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27934#issuecomment-320346138
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the key component here is _running_ Linux binaries on a Darwin machine, right? @puffnfresh is doing some work on transparent VMs for that, but cross-compilation doesn't seem like the core issue here to me.
