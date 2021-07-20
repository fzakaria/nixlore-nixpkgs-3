From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Solve the libGL ABI problem
Date: Tue, 20 Jul 2021 16:00:52 +0000
Message-ID: <31189.c883509287@nixpkgs.nixlore.dev>
In-Reply-To: <31189@nixpkgs.nixlore.dev>
References: <31189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31189#issuecomment-883509287
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The malloc problem from OP would still apply.  (especially when you hint at combining musl and glibc)

EDIT: maybe, if the drivers were built against quite an old glibc and linked everything _except_ glibc statically.
