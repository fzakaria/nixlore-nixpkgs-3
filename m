From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Locales broken on FHSUserEnv
Date: Fri, 15 Mar 2019 22:19:21 +0000
Message-ID: <56347.c473458918@nixpkgs.nixlore.dev>
In-Reply-To: <56347@nixpkgs.nixlore.dev>
References: <56347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56347#issuecomment-473458918
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What I found out so far is that:

Inside the FHSEnv `local-archive` point to `/nix/store/xvj2l5llpmcgx99cl37v5xqpazs38195-glibc-multi-2.27/lib/locale/locale-archive` (Size: 1.8M)
While outside it points to `/nix/store/67b3n3zga54zic8s72vd4sdz1nl4lr0q-glibc-locales-2.27/lib/locale/locale-archive` (Size: 122M)
