From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages broken in master
Date: Thu, 03 Aug 2017 20:57:43 +0000
Message-ID: <27873.c320088132@nixpkgs.nixlore.dev>
In-Reply-To: <27873@nixpkgs.nixlore.dev>
References: <27873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27873#issuecomment-320088132
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mdorman Err sadly when something is broken and then fixed, bisecting is hard because correctness is not monotonic. Can you try doing a build at that commit with the `-n` changed to `-z`? That will rule that out.
