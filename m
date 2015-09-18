From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: xelatex should depend on lmodern fonts
Date: Fri, 18 Sep 2015 19:44:48 +0000
Message-ID: <4324.c141549351@nixpkgs.nixlore.dev>
In-Reply-To: <4324@nixpkgs.nixlore.dev>
References: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324#issuecomment-141549351
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#287 shows no error on your input with just `texlive.combine { inherit (texlive) scheme-basic xetex; };`
