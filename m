From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc manual is not available
Date: Sun, 18 Aug 2019 08:45:16 +0000
Message-ID: <24893.c522303220@nixpkgs.nixlore.dev>
In-Reply-To: <24893@nixpkgs.nixlore.dev>
References: <24893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24893#issuecomment-522303220
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, if anyone wants to attack this issue, I'd suggest to create a separate derivation, so that stdenv bootstrapping isn't complicated by documentation.  _I don't know if it's this case as well, but e.g. it's common that you need heavy dependencies to generate docs._
