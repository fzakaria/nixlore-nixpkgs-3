From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nipype: 1.1.5 -> 1.1.7
Date: Thu, 03 Jan 2019 22:39:15 +0000
Message-ID: <53254.c451300373@nixpkgs.nixlore.dev>
In-Reply-To: <53254@nixpkgs.nixlore.dev>
References: <53254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53254#issuecomment-451300373
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin build is broken because of [`xvfbwrapper`](https://nix-cache.s3.amazonaws.com/log/02l92dwlwld7g6srvkjsyc72yrnwdd4f-python2.7-xvfbwrapper-0.2.9.drv) tests failing.
Maybe we should disable tests for darwin?
