From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive's updmap fails with "can't locate TeXLive/TMUtils.pm" in @INC
Date: Tue, 22 Dec 2015 09:48:48 +0000
Message-ID: <6764.c166569239@nixpkgs.nixlore.dev>
In-Reply-To: <6764@nixpkgs.nixlore.dev>
References: <6764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6764#issuecomment-166569239
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this works well now with the new [texlive](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/default.nix#L1). Reopen if you find a similar problem in there.
