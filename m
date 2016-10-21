From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Python: change default to `python3`
Date: Fri, 21 Oct 2016 02:56:55 +0000
Message-ID: <19626.c255281818@nixpkgs.nixlore.dev>
In-Reply-To: <19626@nixpkgs.nixlore.dev>
References: <19626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19626#issuecomment-255281818
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried merging this into staging and building the darwin stdenv and I didn't notice any difference during the bootstrap. Is LLVM pulling in python2 explicitly?
