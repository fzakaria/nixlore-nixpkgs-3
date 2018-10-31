From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: busybox in bootstrap-tools doesn't work in WSL
Date: Wed, 31 Oct 2018 03:59:52 +0000
Message-ID: <24954.c434553229@nixpkgs.nixlore.dev>
In-Reply-To: <24954@nixpkgs.nixlore.dev>
References: <24954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24954#issuecomment-434553229
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there an easy way to detect WSL? Lots of places we assume that x86_64-linux can also run i686-linux. On WSL it sounds like that won't work (but it can run x86_64-windows!) Maybe we can use the Musl-based bootstrap in that case.
