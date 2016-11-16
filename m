From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.10.1 -> 2.10.2
Date: Wed, 16 Nov 2016 17:25:39 +0000
Message-ID: <20451.c261012076@nixpkgs.nixlore.dev>
In-Reply-To: <20451@nixpkgs.nixlore.dev>
References: <20451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20451#issuecomment-261012076
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox shows ti would only rebuild the following (few) things:

`Building in /tmp/nox-review-ukrk245e: python35Packages.ramlfications nix-exec idea.pycharm-community idea.ruby-mine7 ntopng python27Packages.av rustPlatform.rustRegistry nix-prefetch-hg python35Packages.av heatseeker openmodelica idea.idea-community hydra habitat-sh cabal2nix awesome gitAndTools.git-annex buildkite-agent idea.idea14-community python27Packages.nxt-python gitAndTools.gitSVN python35Packages.pelican qt57.qtwebengine python27Packages.pytest-shutil xprintidle-ng buildbot gitAndTools.gitFull ios-cross-compile rustc python27Packages.git-up gnuradio pfixtools gitAndTools.tig gnuradio-with-packages rabbitvcs python35Packages.pytest-virtualenv python27Packages.klaus pass python35Packages.pytest-shutil rustfmt loc python27Packages.pelican idea.ruby-mine gnuradio-ais vimPlugins.pluginnames2nix idea.idea15-ultimate python27Packages.pyutil python27Packages.setuptoolsTrial megaglest cvs_fast_export buildbot-worker bup idea.ruby-mine8 gnuradio-osmosdr python27Packages.limnoria gitlab python27Packages.pytest-server-fixtures idea.webstorm rustracer python27Packages.ramlfications gnuradio-rds rkt nox python27Packages.setuptools-git hhvm libceph ceph gitAndTools.darcsToGit mercurialFull python27Packages.rpkg python27Packages.hg-git ripgrep dotnetPackages.GitVersionTree inspectrum gibo idea.phpstorm idea.idea-ultimate camlistore cfdyndns go2nix python27Packages.github-cli tvheadend python35Packages.setuptools-git libbladeRF habitat vulkan-loader src rainicorn reposurgeon r10k idea.clion git-cola idea.clion1 qtpass xtitle utox gitAndTools.transcrypt python27Packages.zfec samba4Full buildbot-ui python35Packages.pytest-server-fixtures nix-prefetch-scripts rustracerd gitlab-workhorse bareos gitAndTools.svn2git purple-facebook rofi-pass python27Packages.fedpkg buildbot-full gitMinimal python27Packages.powerline luakit simavr git mercurial gqrx python35Packages.limnoria pbrt python35Packages.powerline git-latexdiff tortoisehg android-studio python27Packages.pytest-virtualenv tahoelafs dolphinEmuMaster idea.webstorm11 snabb idea.pycharm-professional cargo factor-lang idea.webstorm10 matrix-synapse kde4.calligra gitAndTools.git-remote-hg gnuradio-nacl gnuradio-gsm nix-prefetch-git python35Packages.git-up vimPlugins.YouCompleteMe cide gitAndTools.gitFastExport pijul python35Packages.setuptoolsTrial mergerfs gitolite opengrok qgroundcontrol bundix qt5.qtwebengine idea.idea14-ultimate gitAndTools.diff-so-fancy idea.phpstorm10 python27Packages.dulwich gitAndTools.stgit python35Packages.github-cli altcoins.ethabi`
