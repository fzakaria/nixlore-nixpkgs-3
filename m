From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document updating the packages in TeXLive
Date: Mon, 07 Mar 2016 14:54:40 +0000
Message-ID: <13736.c193281885@nixpkgs.nixlore.dev>
In-Reply-To: <13736@nixpkgs.nixlore.dev>
References: <13736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13736#issuecomment-193281885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- All versions are exactly from TeX Live 2015, as released upstream.
- The generation commands are written at the inclusion point of the generated files. (It's possible there are some small bugs in there.)
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/default.nix#L46
  - https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/typesetting/tex/texlive-new/default.nix#L57

I assumed we would mostly wait for upstream to release the 2016 version and jump to that, as NixOS.org seems to have too few users to test our own collection thoroughly.
