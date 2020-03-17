From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] engelsystem: init at 3.1.0
Date: Tue, 17 Mar 2020 11:26:07 +0000
Message-ID: <82753.c600019284@nixpkgs.nixlore.dev>
In-Reply-To: <82753@nixpkgs.nixlore.dev>
References: <82753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82753#issuecomment-600019284
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What I ment are both of the symlinks one pointing to etc, and one pointing to /var/lib
>
> The symlinks in the derivation look fine to me.

@Mic92 look at the code. There are two symlinks that are basically no-ops AFAICT because they link to the build directory in the installPhase.
