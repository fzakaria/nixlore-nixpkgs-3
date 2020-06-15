From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nvidia: prime render offload
Date: Mon, 15 Jun 2020 12:26:19 +0000
Message-ID: <66601.c644101012@nixpkgs.nixlore.dev>
In-Reply-To: <66601@nixpkgs.nixlore.dev>
References: <66601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66601#issuecomment-644101012
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should undo the first change, and modify the second change so that it describes how to enable sync mode for _both_ 20.09 (unstable) and 20.03.

I have done this now, and also cleaned up some syntax: https://nixos.wiki/index.php?title=Nvidia&diff=4266&oldid=4211
