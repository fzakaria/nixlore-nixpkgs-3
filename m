From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add libbitcoin 1.0.10
Date: Fri, 04 Oct 2013 21:36:12 +0000
Message-ID: <964.c25731737@nixpkgs.nixlore.dev>
In-Reply-To: <964@nixpkgs.nixlore.dev>
References: <964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/964#issuecomment-25731737
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above holds if it uses the commands (which I suppose). If it dlopened the library, then it should be enough to patchelf the RPATH.
