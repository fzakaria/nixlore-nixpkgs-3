From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_texlive.pdfpages_don=E2=80=99t_work_with_LuaTeX_(and_*do*_w?= =?utf-8?q?ith_pdflatex/xelatex)?=
Date: Mon, 13 Jun 2016 09:25:13 +0000
Message-ID: <16193.c225530885@nixpkgs.nixlore.dev>
In-Reply-To: <16193@nixpkgs.nixlore.dev>
References: <16193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16193#issuecomment-225530885
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I confused context with luatex :-/ but it might still apply as it's certainly much less tested here than e.g. latex.

I managed to create most of our current texlive packaging, but such issues were resolved mainly by trial-and-error, as I could find no good documentation about it anywhere. https://github.com/NixOS/nixpkgs/pull/14681 seems closely related.
