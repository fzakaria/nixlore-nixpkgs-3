From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Wed, 15 Apr 2020 00:10:05 +0000
Message-ID: <85229.c613742565@nixpkgs.nixlore.dev>
In-Reply-To: <85229@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#issuecomment-613742565
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it might be preferable (even though ugly) to symlink the inherited themes into the output. Relying on `propagatedUserEnvPkgs` is just too big of a violation of encapsulation and purity for my taste.
