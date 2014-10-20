From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.tmpSize option to adjust tmpfs size at /tmp
Date: Mon, 20 Oct 2014 10:14:12 +0000
Message-ID: <4593.c59722628@nixpkgs.nixlore.dev>
In-Reply-To: <4593@nixpkgs.nixlore.dev>
References: <4593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4593#issuecomment-59722628
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If someone activates tmp on tmpfs they probably expect it to be available
on boot too.
