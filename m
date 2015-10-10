From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa_noglu: Bump LLVM version
Date: Sat, 10 Oct 2015 17:42:43 +0000
Message-ID: <10304.c147112073@nixpkgs.nixlore.dev>
In-Reply-To: <10304@nixpkgs.nixlore.dev>
References: <10304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10304#issuecomment-147112073
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mesa causes a large rebuild. Anything that uses gtk or qt depends on it, for example, so I put such changes to staging.
