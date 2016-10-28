From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia X11 drivers: long and short lived branch
Date: Fri, 28 Oct 2016 18:20:41 +0000
Message-ID: <19955.c256992029@nixpkgs.nixlore.dev>
In-Reply-To: <19955@nixpkgs.nixlore.dev>
References: <19955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19955#issuecomment-256992029
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe create `nvidiaShortLived` and `nvidiaLongLived` and turn `nvidia` into an alias towards the long lived version? It would be easy enough to pick which one you like then.
Also, do we really need all the legacy versions? Is there benefit to keeping them around?
