From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Issue using pandoc and pdflatex
Date: Sun, 09 Dec 2018 11:28:09 +0000
Message-ID: <25224.c445529472@nixpkgs.nixlore.dev>
In-Reply-To: <25224@nixpkgs.nixlore.dev>
References: <25224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25224#issuecomment-445529472
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not aware of that.  Still, *TeX typically does report what's missing &ndash; `lmodern.sty` in this case.  What I used to do in these cases: I kept the `*.tlpdb` file from upstream, as it contains file lists for all TeX Live packages, and I searched that manually for the missing files...
