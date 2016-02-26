From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayManager module: Add assertion to have at least one session
Date: Fri, 26 Feb 2016 23:23:53 +0000
Message-ID: <11425.c189523674@nixpkgs.nixlore.dev>
In-Reply-To: <11425@nixpkgs.nixlore.dev>
References: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425#issuecomment-189523674
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a good idea but users can also have an executable `~/.xsession` file. In that case they don't need any window manager installed on the system level. Since it's hard to test I will assume that it's not possible to implement this idea.

Feel free to re-open the PR if you have any idea of how to do this.
