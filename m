From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia X11 drivers: long and short lived branch
Date: Fri, 28 Oct 2016 19:53:30 +0000
Message-ID: <19955.c257012909@nixpkgs.nixlore.dev>
In-Reply-To: <19955@nixpkgs.nixlore.dev>
References: <19955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19955#issuecomment-257012909
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Legacy versions are there because some major bumps drop support for some sets of older cards; so some people can't use any newer branches.
- Switching to short-lived is fine on unstable/master, and I think it's not really worth it maintaining both branches in there. Still, it's probably better to keep the long-lived one on the stable branch.
