From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UIDs are not assigned for all service module users
Date: Fri, 19 Jul 2019 14:49:14 +0000
Message-ID: <60732.c513258523@nixpkgs.nixlore.dev>
In-Reply-To: <60732@nixpkgs.nixlore.dev>
References: <60732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60732#issuecomment-513258523
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil That sounds good to me, but I don't know the reasons behind the unallocated user id ranges (101-399, and 500-999).

I guess a problem would still exist if someone tried to statically assign a system user id that had already been automatically assigned. It seems likely that case can be an error during the nixos-rebuild.
