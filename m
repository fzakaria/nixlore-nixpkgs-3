From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ruby depends on gcc at runtime (through groff)
Date: Mon, 31 Oct 2016 21:16:02 +0000
Message-ID: <20027.c257422967@nixpkgs.nixlore.dev>
In-Reply-To: <20027@nixpkgs.nixlore.dev>
References: <20027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20027#issuecomment-257422967
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it's in there just to fix non-chrooted builds, so the run-time dependency is probably not needed (/ wasn't intended).
