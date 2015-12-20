From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs:Always import from /dev/disk/by-id
Date: Sun, 20 Dec 2015 17:20:53 +0000
Message-ID: <11668.c166136299@nixpkgs.nixlore.dev>
In-Reply-To: <11668@nixpkgs.nixlore.dev>
References: <11668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11668#issuecomment-166136299
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'll write a patch that lets you pick the directory. That could apply to both 15.09 and unstable, with different defaults.
