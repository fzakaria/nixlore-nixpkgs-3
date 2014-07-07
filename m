From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages: add ghcForStatic
Date: Mon, 07 Jul 2014 10:47:21 +0000
Message-ID: <3194.c48164232@nixpkgs.nixlore.dev>
In-Reply-To: <3194@nixpkgs.nixlore.dev>
References: <3194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3194#issuecomment-48164232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated. This will result into recompilation of all haskell stuff, so the interested people should test before merging. Otherwise we might find soon that e.g. zlib or something is also causing problems. 

Also, I read this links glibc in statically, which can cause problems running on a system with even a slightly different version of (g)libc (they write). http://stackoverflow.com/questions/8657908/deploying-yesod-to-heroku-cant-build-statically/8658468#8658468
