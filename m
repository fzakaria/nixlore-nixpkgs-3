From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 21:29:32 +0000
Message-ID: <20027.c257426150@nixpkgs.nixlore.dev>
In-Reply-To: <20027@nixpkgs.nixlore.dev>
References: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027#issuecomment-257426150
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's mostly ruby itself, helped by glibc and coreutils (which are almost always needed anyway).
