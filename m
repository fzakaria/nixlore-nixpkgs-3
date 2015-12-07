From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renoise_beta: init / improvment (3.1.0 beta 4)
Date: Mon, 07 Dec 2015 08:39:45 +0000
Message-ID: <11363.c162448781@nixpkgs.nixlore.dev>
In-Reply-To: <11363@nixpkgs.nixlore.dev>
References: <11363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11363#issuecomment-162448781
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So there's a fundamental problem, right? They won't allow changing the binaries, but we use that as the easiest way to fix linkage for nix-packaged stuff. I assume a more elaborate work-around will be needed, as upstream doesn't seem to want to allow any modification.
