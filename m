From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] x11vnc: 0.9.13 -> 0.9.15, adding maintainer
Date: Wed, 17 Oct 2018 08:31:28 +0000
Message-ID: <48613.c430538498@nixpkgs.nixlore.dev>
In-Reply-To: <48613@nixpkgs.nixlore.dev>
References: <48613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48613#issuecomment-430538498
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@markuskowa 
> If you can't make it work, just open a new PR and ping me.

I added one more commit to exclude the currently nonfunctional script `Xdummy` from the build process that would otherwise get put into bin. I think this should be okay for now, since its absence in the current upstream version means there's no regression of functionality by doing this.
I'd see if I can figure out a fix if there's demand for it (never needed the affected switch `-xdummy` before), however it might take awhile.
