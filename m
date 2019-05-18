From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Sat, 18 May 2019 20:10:38 +0000
Message-ID: <59105.c493703960@nixpkgs.nixlore.dev>
In-Reply-To: <59105@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#issuecomment-493703960
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel built for me last time I checked. Though
> Maybe pin them to a revision, or apply the patches to the kernel sources that the fork is at.

Still stands and eval is failing (you should probably do `fetchFromGitHub` not from `args`)

Also, since this is an older version of the kernels because the patches aren't kept in sync for long that can have security implications...
