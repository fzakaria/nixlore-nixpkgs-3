From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openjdk: 1.8.0_102-04 -> 1.8.0_102-14
Date: Wed, 31 Aug 2016 19:42:55 +0000
Message-ID: <17848.c243877780@nixpkgs.nixlore.dev>
In-Reply-To: <17848@nixpkgs.nixlore.dev>
References: <17848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17848#issuecomment-243877780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NeQuissimus: you're sure that `$out/jre` is the right location? It seems rather high in the hierarchy, though I don't think it will matter (we don't respect FHS anyway).
