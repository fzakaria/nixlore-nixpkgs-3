From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pre-generate fontconfig caches
Date: Fri, 29 Jan 2016 13:44:47 +0000
Message-ID: <12668.c176760905@nixpkgs.nixlore.dev>
In-Reply-To: <12668@nixpkgs.nixlore.dev>
References: <12668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12668#issuecomment-176760905
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reorder seems fine. I just hope that the formulation from docs doesn't mean that fontconfig will read caches also only from the first accessible directory. If it did, I suppose we would have to patch fontconfig.
