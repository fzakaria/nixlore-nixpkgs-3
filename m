From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Biber and BibLatex incompatibility
Date: Mon, 18 May 2020 18:26:50 +0000
Message-ID: <88067.c630358815@nixpkgs.nixlore.dev>
In-Reply-To: <88067@nixpkgs.nixlore.dev>
References: <88067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88067#issuecomment-630358815
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of biber that we ship corresponds to `texlive.biblatex`. `tectonic` ships with texlive 2018 (tectonic-typesetting/tectonic-staging#9). And doesn't yet have a builtin solution for biber tectonic-typesetting/tectonic#35. You can try overriding biber to version 2.11, which should be compatible.

cc @lluchs as maintainer of `tectonic`
