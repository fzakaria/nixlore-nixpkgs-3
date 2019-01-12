From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 12 Jan 2019 12:01:57 +0000
Message-ID: <53483.c453742085@nixpkgs.nixlore.dev>
In-Reply-To: <53483@nixpkgs.nixlore.dev>
References: <53483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53483#issuecomment-453742085
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know of any blockers?

Hydra link: https://hydra.nixos.org/eval/1499909?compare=1499904  It's a bit messy due to various transient problems: on darwin it was one machine killing builds (usually during unpacking), on aarch64 big builds sometimes time out now.  Still, there's some security stuff and a fix for a possibly nasty [gtk3 problem](https://github.com/NixOS/nixpkgs/pull/53736), so **I'd be inclined to merge to master within one day**.
