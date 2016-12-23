From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libssh2: 1.7.0 -> 1.8.0
Date: Fri, 23 Dec 2016 08:59:19 +0000
Message-ID: <21328.c268959237@nixpkgs.nixlore.dev>
In-Reply-To: <21328@nixpkgs.nixlore.dev>
References: <21328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21328#issuecomment-268959237
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm slow now. Curl seems rather unfriendly, overriding the default expression setting in the default attribute... My tool shows ~5k rebuilds on x86_linux.

No security implications are known? I'd probably prefer to wait with adding mass-rebuild stuff to staging - let it settle, fix larger problems if any and merge to master, as we have some security fix(es) in there.
