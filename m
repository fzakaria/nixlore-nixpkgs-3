From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texLive: xelatex should depend on lmodern fonts
Date: Fri, 18 Sep 2015 19:54:54 +0000
Message-ID: <4324.c141551166@nixpkgs.nixlore.dev>
In-Reply-To: <4324@nixpkgs.nixlore.dev>
References: <4324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4324#issuecomment-141551166
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, actually it does produce problems when adding `\begin{document} \end{document}`, as polyglossia isn't found. Adding just that one isn't enough, too. There do seem to be some underspecified dependencies, but I just took those from upstream... I know Fedora generator does try some automatic dependency detection when building the binary packages.
