From: "pingiun" <pingiun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex 2019.12.20 -> 2020.8.1
Date: Wed, 29 Jan 2020 09:14:55 +0000
Message-ID: <78754.c579664155@nixpkgs.nixlore.dev>
In-Reply-To: <78754@nixpkgs.nixlore.dev>
References: <78754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78754#issuecomment-579664155
X-GitHub-Login: pingiun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Output of nix-shell -p nixpkgs-review --run "nixpkgs-review wip":

7 package failed to build:
python27Packages.secure python37Packages.ibis-framework python38Packages.ibis-framework python38Packages.spacy python38Packages.textacy python38Packages.wordfreq topydo

115 package built:
aws-sam-cli azure-cli backblaze-b2 buku calibre ceph ceph-client cookiecutter csvs-to-sqlite datasette deja-dup duplicity duply errbot fava flexget git-revise home-assistant-cli http-prompt httpie libceph mnemosyne mwic octoprint paperless papis python27Packages.arrow python27Packages.awesome-slugify python27Packages.cookiecutter python27Packages.dateparser python27Packages.django-q python27Packages.guessit python27Packages.jinja2_time python27Packages.maya python27Packages.python-binance rainbowstream python27Packages.rebulk python27Packages.regex python27Packages.stravalib python27Packages.subliminal python27Packages.transformers python37Packages.arrow python37Packages.awesome-slugify python37Packages.backports_functools_lru_cache python37Packages.black python37Packages.cheroot python37Packages.cherrypy python37Packages.dateparser python37Packages.django-q python37Packages.flask-common python37Packages.guessit python37Packages.habanero python37Packages.httpbin python37Packages.hyperkitty python37Packages.ics python37Packages.irc python37Packages.jaraco_collections python37Packages.jaraco_functools python37Packages.jaraco_logging python37Packages.jaraco_text python37Packages.jinja2_time python37Packages.knack python37Packages.mailman-web python37Packages.maya python37Packages.mesa python37Packages.nvchecker python37Packages.portend python37Packages.pyalgotrade python37Packages.pyls-black python37Packages.pytest-black python37Packages.pytest-httpbin python37Packages.python-binance python37Packages.rainbowstream python37Packages.rebulk python37Packages.regex python37Packages.secure python37Packages.spacy python37Packages.stravalib python37Packages.stumpy python37Packages.subliminal python37Packages.tatsu python37Packages.tempora python37Packages.textacy python37Packages.transformers python37Packages.uarray python37Packages.vcrpy python37Packages.wordfreq python37Packages.ws4py python37Packages.zerobin python38Packages.awesome-slugify python38Packages.csvs-to-sqlite python38Packages.dateparser python38Packages.flask-common python38Packages.guessit python38Packages.habanero python38Packages.httpbin python38Packages.knack python38Packages.maya python38Packages.nvchecker python38Packages.papis python38Packages.pytest-httpbin python38Packages.python-binance python38Packages.rebulk python38Packages.regex python38Packages.secure python38Packages.subliminal python38Packages.tatsu python38Packages.transformers python38Packages.vcrpy rapid-photo-downloader samba4Full tribler uberwriter watson webmacs
