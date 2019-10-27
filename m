From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] texlive: 2018 -> 2019, poppler: 0.74.0 -> 0.81.0
Date: Sun, 27 Oct 2019 02:32:15 +0000
Message-ID: <71419.c546656080@nixpkgs.nixlore.dev>
In-Reply-To: <71419@nixpkgs.nixlore.dev>
References: <71419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71419#issuecomment-546656080
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-review on x86_64-darwin (no sandboxing)

> 41 package are marked as broken and were skipped:
> asciidoc-full asciidoc-full-with-plugins asymptote btrbk fgallery frescobaldi gazebo gazebo-headless gazeboSimulator.gazebo6 gazeboSimulator.gazebo6-headless gazeboSimulator.gazebo7 gazeboSimulator.gazebo7-headless gimpPlugins.gmic gimpPlugins.ufraw gmic-qt-krita gnome3.nautilus-python grass green-pdfviewer gscan2pdf lilypond lilypond-unstable lilypond-with-fonts mate.atril odpdown pdfmod perl528Packages.Po4a perl530Packages.Po4a photoqt python27Packages.cartopy python27Packages.pypandoc python37Packages.paperwork-backend python37Packages.pypandoc python38Packages.paperwork-backend python38Packages.pypandoc racket recoll saga spark udiskie ufraw zathura
>
> 29 package failed to build:
> dwarf-fortress-packages.dwarf-fortress-full giac-with-xcas haskellPackages.H haskellPackages.inline-r libsForQt512.poppler python27Packages.fiona python27Packages.geopandas python27Packages.neurotools python27Packages.poppler-qt5 python27Packages.pplpy python27Packages.rasterio python27Packages.rpy2 python27Packages.worldengine python37Packages.cartopy python37Packages.fiona python37Packages.geopandas python37Packages.osmnx python37Packages.poppler-qt5 python37Packages.python-mapnik python37Packages.rasterio python37Packages.rpy2 python38Packages.cartopy python38Packages.fiona python38Packages.fpylll python38Packages.poppler-qt5 python38Packages.pplpy python38Packages.python-mapnik python38Packages.rasterio python38Packages.rpy2
>
> 64 package were build:
> auctex biber cddlib dblatex dblatexFull diff-pdf dwarf-fortress-packages.dwarf-therapist-original eclib gdal gdal_2 gfan giac gimp herwig lcalc libLAS libsForQt5.poppler lumina.lumina-pdf mapnik mcgrid ne openorienteering-mapper pari pdf2svg pdfgrep pdfpc pdftag poppler poppler_gi poppler_min poppler_utils pynac python27Packages.cypari2 python27Packages.cysignals python27Packages.fpylll python27Packages.pdf2image python27Packages.pdftotext python27Packages.pypoppler python27Packages.python-mapnik rivet python27Packages.tilestache python37Packages.cypari2 python37Packages.cysignals python37Packages.fpylll python37Packages.gdal python37Packages.pdf2image python37Packages.pdftotext python37Packages.pplpy worldengine-cli python38Packages.cypari2 python38Packages.cysignals python38Packages.gdal python38Packages.pdf2image python38Packages.pdftotext python38Packages.worldengine racket-minimal ripgrep-all sherpa singular texlive.combined.scheme-basic texlive.combined.scheme-small thepeg tikzit xournal
