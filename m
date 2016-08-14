From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive-new: mktextfm: mf command not found
Date: Sun, 14 Aug 2016 10:22:01 +0000
Message-ID: <17717.c239666227@nixpkgs.nixlore.dev>
In-Reply-To: <17717@nixpkgs.nixlore.dev>
References: <17717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17717#issuecomment-239666227
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, yes, I know about that. I specifically purged metafont from the most basic dependencies, because it needs nontrivial dependencies and "standard LaTeX making" don't require it.

Do you think the situation would be better if `mktextfm` was removed from envs without metafont? I don't really know what most of the `mktex*` executables are for...
