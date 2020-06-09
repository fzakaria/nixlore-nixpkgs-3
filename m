From: "rikhuijzer" <rikhuijzer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia_13 doesn't build
Date: Tue, 09 Jun 2020 19:50:55 +0000
Message-ID: <82008.c641534026@nixpkgs.nixlore.dev>
In-Reply-To: <82008@nixpkgs.nixlore.dev>
References: <82008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82008#issuecomment-641534026
X-GitHub-Login: rikhuijzer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@olynch ~~That sounds very interesting. I was not able to run Julia 1.4 based on your instructions. Do you happen to have a link to a good reference, or even your .nix files?~~
EDIT: Obviously, I could just have checked your GitHub repositories. [Found it](https://github.com/olynch/coronavirus-analysis/blob/master/shell.nix) and Julia 1.4 is working for me now. Thanks.
EDIT2: Even [Weave](https://github.com/JunoLab/Weave.jl) works now unlike in `pkgs.julia_11`. Awesome
