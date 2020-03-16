From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [20.03] texlive: 2019 -> 2019-final
Date: Mon, 16 Mar 2020 07:21:31 +0000
Message-ID: <82676.c599382182@nixpkgs.nixlore.dev>
In-Reply-To: <82676@nixpkgs.nixlore.dev>
References: <82676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82676#issuecomment-599382182
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a report from nixpkgs-review:
```
7 package failed to build:
modem-manager-gui nuweb python37Packages.rpy2 python38Packages.rpy2 sage sageWithDoc texlive.combined.scheme-infraonly

94 package built:
R adapta-gtk-theme asciidocFull asciidoc-full-with-plugins asymptote auctex autofs5 biber btrbk cddlib chrome-gnome-shell dblatex dblatexFull denemo digikam disorderfs dwarf-fortress-packages.dwarf-fortress-full dwarf-fortress-packages.dwarf-therapist dwarf-fortress-packages.dwarf-therapist-original eclib enblendenfuse eukleides frescobaldi gfan giac giac-with-xcas gnome3.gnome-control-center gnome3.gnome-session gnome3.gnome-shell gnome3.gnome-terminal gnome3.gnome-tweak-tool gnome3.pomodoro gnomeExtensions.gsconnect gp2c herwig hugin ipe lcalc lilypond lilypond-unstable lilypond-with-fonts manim mcgrid mitscheme mitschemeX11 ne openmolcas pantheon.elementary-session-settings pari perl528Packages.Po4a perl530Packages.Po4a polymake pynac python27Packages.cypari2 python27Packages.cysignals python27Packages.fpylll python27Packages.pplpy python27Packages.pypandoc rivet python27Packages.rpy2 python27Packages.sphinxcontrib-tikz python37Packages.cypari2 python37Packages.cysignals python37Packages.fpylll python37Packages.pplpy python37Packages.pypandoc python37Packages.sphinxcontrib-tikz python38Packages.cypari2 python38Packages.cysignals python38Packages.fpylll python38Packages.pplpy python38Packages.pypandoc python38Packages.sphinxcontrib-tikz rWrapper rstudio rstudioWrapper sherpa singular skribilo solfege sssd sympow texlive.combined.scheme-basic texlive.combined.scheme-context texlive.combined.scheme-full texlive.combined.scheme-gust texlive.combined.scheme-medium texlive.combined.scheme-minimal texlive.combined.scheme-small texlive.combined.scheme-tetex texmacs thepeg uberwriter udiskie
```
The failure in `texlive.combined.scheme-infraonly` is a known one and is irrelevant.
