From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Oh My Fish for Fish shell
Date: Sun, 14 Feb 2021 01:59:42 +0000
Message-ID: <68886.c778708017@nixpkgs.nixlore.dev>
In-Reply-To: <68886@nixpkgs.nixlore.dev>
References: <68886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68886#issuecomment-778708017
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, it just looks like a copy-paste. Just a giant install phase.

TREE
```

outra/result--/
└── share
    └── oh-my-zsh
        ├── cache
        ├── CODE_OF_CONDUCT.md
        ├── CONTRIBUTING.md
        ├── custom
        │   ├── example.zsh
        │   ├── plugins
        │   │   └── example
        │   │       └── example.plugin.zsh
        │   └── themes
        │       └── example.zsh-theme
        ├── lib
        │   ├── bzr.zsh
        │   ├── clipboard.zsh
        │   ├── cli.zsh
        │   ├── compfix.zsh
        │   ├── completion.zsh
        │   ├── correction.zsh
        │   ├── diagnostics.zsh
        │   ├── directories.zsh
        │   ├── functions.zsh
        │   ├── git.zsh
        │   ├── grep.zsh
        │   ├── history.zsh
        │   ├── key-bindings.zsh
        │   ├── misc.zsh
        │   ├── nvm.zsh
        │   ├── prompt_info_functions.zsh
        │   ├── spectrum.zsh
        │   ├── termsupport.zsh
        │   └── theme-and-appearance.zsh
        ├── log
        ├── oh-my-zsh.sh
        ├── plugins
        │   ├── adb
        │   │   ├── _adb
        │   │   └── README.md
        │   ├── alias-finder
        │   │   ├── alias-finder.plugin.zsh
        │   │   └── README.md
        │   ├── ansible
        │   │   ├── ansible.plugin.zsh
        │   │   └── README.md
        │   ├── ant
        │   │   ├── ant.plugin.zsh
        │   │   └── README.md
        │   ├── apache2-macports
        │   │   ├── apache2-macports.plugin.zsh
        │   │   └── README.md
        │   ├── arcanist
        │   │   ├── arcanist.plugin.zsh
        │   │   └── README.md
        │   ├── archlinux
        │   │   ├── archlinux.plugin.zsh
        │   │   └── README.md
        │   ├── asdf
        │   │   ├── asdf.plugin.zsh
        │   │   └── README.md
        │   ├── autoenv
        │   │   ├── autoenv.plugin.zsh
        │   │   └── README.md
        │   ├── autojump
        │   │   ├── autojump.plugin.zsh
        │   │   └── README.md
        │   ├── autopep8
        │   │   ├── _autopep8
        │   │   └── README.md
        │   ├── aws
        │   │   ├── aws.plugin.zsh
        │   │   └── README.md
        │   ├── battery
        │   │   ├── battery.plugin.zsh
        │   │   └── README.md
        │   ├── bazel
        │   │   ├── _bazel
        │   │   └── README.md
        │   ├── bbedit
        │   │   ├── bbedit.plugin.zsh
        │   │   └── README.md
        │   ├── bgnotify
        │   │   ├── bgnotify.plugin.zsh
        │   │   └── README.md
        │   ├── boot2docker
        │   │   ├── _boot2docker
        │   │   └── README.md
        │   ├── bower
        │   │   ├── _bower
        │   │   ├── bower.plugin.zsh
        │   │   └── README.md
        │   ├── branch
        │   │   ├── branch.plugin.zsh
        │   │   └── README.md
        │   ├── brew
        │   │   ├── brew.plugin.zsh
        │   │   └── README.md
        │   ├── bundler
        │   │   ├── _bundler
        │   │   ├── bundler.plugin.zsh
        │   │   └── README.md
        │   ├── cabal
        │   │   ├── cabal.plugin.zsh
        │   │   └── README.md
        │   ├── cake
        │   │   ├── cake.plugin.zsh
        │   │   └── README.md
        │   ├── cakephp3
        │   │   ├── cakephp3.plugin.zsh
        │   │   └── README.md
        │   ├── capistrano
        │   │   ├── _capistrano
        │   │   ├── capistrano.plugin.zsh
        │   │   └── README.md
        │   ├── cargo
        │   │   ├── _cargo
        │   │   └── README.md
        │   ├── cask
        │   │   ├── cask.plugin.zsh
        │   │   └── README.md
        │   ├── catimg
        │   │   ├── catimg.plugin.zsh
        │   │   ├── catimg.sh
        │   │   ├── colors.png
        │   │   └── README.md
        │   ├── celery
        │   │   ├── _celery
        │   │   └── README.md
        │   ├── chruby
        │   │   ├── chruby.plugin.zsh
        │   │   └── README.md
        │   ├── chucknorris
        │   │   ├── chucknorris.plugin.zsh
        │   │   ├── fortunes
        │   │   │   └── chucknorris
        │   │   └── README.md
        │   ├── cloudapp
        │   │   ├── cloudapp.plugin.zsh
        │   │   └── README.md
        │   ├── cloudfoundry
        │   │   ├── cloudfoundry.plugin.zsh
        │   │   └── README.md
        │   ├── codeclimate
        │   │   ├── _codeclimate
        │   │   └── README.md
        │   ├── coffee
        │   │   ├── _coffee
        │   │   ├── coffee.plugin.zsh
        │   │   └── README.md
        │   ├── colemak
        │   │   ├── colemak-less
        │   │   ├── colemak.plugin.zsh
        │   │   └── README.md
        │   ├── colored-man-pages
        │   │   ├── colored-man-pages.plugin.zsh
        │   │   ├── nroff
        │   │   └── README.md
        │   ├── colorize
        │   │   ├── colorize.plugin.zsh
        │   │   └── README.md
        │   ├── command-not-found
        │   │   ├── command-not-found.plugin.zsh
        │   │   └── README.md
        │   ├── common-aliases
        │   │   ├── common-aliases.plugin.zsh
        │   │   └── README.md
        │   ├── compleat
        │   │   ├── compleat.plugin.zsh
        │   │   └── README.md
        │   ├── composer
        │   │   ├── composer.plugin.zsh
        │   │   └── README.md
        │   ├── copybuffer
        │   │   ├── copybuffer.plugin.zsh
        │   │   └── README.md
        │   ├── copydir
        │   │   ├── copydir.plugin.zsh
        │   │   └── README.md
        │   ├── copyfile
        │   │   ├── copyfile.plugin.zsh
        │   │   └── README.md
        │   ├── cp
        │   │   ├── cp.plugin.zsh
        │   │   └── README.md
        │   ├── cpanm
        │   │   ├── _cpanm
        │   │   └── README.md
        │   ├── dash
        │   │   ├── dash.plugin.zsh
        │   │   └── README.md
        │   ├── debian
        │   │   ├── debian.plugin.zsh
        │   │   └── README.md
        │   ├── dircycle
        │   │   ├── dircycle.plugin.zsh
        │   │   └── README.md
        │   ├── direnv
        │   │   ├── direnv.plugin.zsh
        │   │   └── README.md
        │   ├── dirhistory
        │   │   ├── dirhistory.plugin.zsh
        │   │   └── README.md
        │   ├── dirpersist
        │   │   ├── dirpersist.plugin.zsh
        │   │   └── README.md
        │   ├── django
        │   │   ├── django.plugin.zsh
        │   │   └── README.md
        │   ├── dnf
        │   │   ├── dnf.plugin.zsh
        │   │   └── README.md
        │   ├── dnote
        │   │   ├── _dnote
        │   │   └── README.md
        │   ├── docker
        │   │   ├── _docker
        │   │   └── README.md
        │   ├── docker-compose
        │   │   ├── _docker-compose
        │   │   ├── docker-compose.plugin.zsh
        │   │   └── README.md
        │   ├── docker-machine
        │   │   ├── _docker-machine
        │   │   ├── docker-machine.plugin.zsh
        │   │   └── README.md
        │   ├── doctl
        │   │   ├── doctl.plugin.zsh
        │   │   └── README.md
        │   ├── dotenv
        │   │   ├── dotenv.plugin.zsh
        │   │   └── README.md
        │   ├── dotnet
        │   │   ├── dotnet.plugin.zsh
        │   │   └── README.md
        │   ├── droplr
        │   │   ├── droplr.plugin.zsh
        │   │   └── README.md
        │   ├── drush
        │   │   ├── drush.complete.sh
        │   │   ├── drush.plugin.zsh
        │   │   └── README.md
        │   ├── eecms
        │   │   ├── eecms.plugin.zsh
        │   │   └── README.md
        │   ├── emacs
        │   │   ├── emacsclient.sh
        │   │   ├── emacs.plugin.zsh
        │   │   └── README.md
        │   ├── ember-cli
        │   │   ├── ember-cli.plugin.zsh
        │   │   └── README.md
        │   ├── emoji
        │   │   ├── emoji-char-definitions.zsh
        │   │   ├── emoji-data.txt
        │   │   ├── emoji.plugin.zsh
        │   │   ├── README.md
        │   │   └── update_emoji.pl
        │   ├── emoji-clock
        │   │   ├── emoji-clock.plugin.zsh
        │   │   └── README.md
        │   ├── emotty
        │   │   ├── emotty_emoji_set.zsh
        │   │   ├── emotty_floral_set.zsh
        │   │   ├── emotty_love_set.zsh
        │   │   ├── emotty_nature_set.zsh
        │   │   ├── emotty.plugin.zsh
        │   │   ├── emotty_stellar_set.zsh
        │   │   ├── emotty_zodiac_set.zsh
        │   │   └── README.md
        │   ├── encode64
        │   │   ├── encode64.plugin.zsh
        │   │   └── README.md
        │   ├── extract
        │   │   ├── _extract
        │   │   ├── extract.plugin.zsh
        │   │   └── README.md
        │   ├── fabric
        │   │   ├── _fab
        │   │   ├── fabric.plugin.zsh
        │   │   └── README.md
        │   ├── fancy-ctrl-z
        │   │   ├── fancy-ctrl-z.plugin.zsh
        │   │   └── README.md
        │   ├── fasd
        │   │   ├── fasd.plugin.zsh
        │   │   └── README.md
        │   ├── fastfile
        │   │   ├── fastfile.plugin.zsh
        │   │   └── README.md
        │   ├── fbterm
        │   │   ├── fbterm.plugin.zsh
        │   │   └── README.md
        │   ├── fd
        │   │   ├── _fd
        │   │   └── README.md
        │   ├── fedora
        │   │   ├── fedora.plugin.zsh
        │   │   └── README.md
        │   ├── firewalld
        │   │   ├── firewalld.plugin.zsh
        │   │   └── README.md
        │   ├── flutter
        │   │   ├── _flutter
        │   │   ├── flutter.plugin.zsh
        │   │   └── README.md
        │   ├── forklift
        │   │   ├── forklift.plugin.zsh
        │   │   └── README.md
        │   ├── fossil
        │   │   ├── fossil.plugin.zsh
        │   │   └── README.md
        │   ├── frontend-search
        │   │   ├── frontend-search.plugin.zsh
        │   │   ├── _frontend-search.sh
        │   │   └── README.md
        │   ├── fzf
        │   │   ├── fzf.plugin.zsh
        │   │   └── README.md
        │   ├── gas
        │   │   ├── _gas
        │   │   └── README.md
        │   ├── gatsby
        │   │   ├── _gatsby
        │   │   └── README.md
        │   ├── gb
        │   │   ├── _gb
        │   │   └── README.md
        │   ├── gcloud
        │   │   ├── gcloud.plugin.zsh
        │   │   └── README.md
        │   ├── geeknote
        │   │   ├── _geeknote
        │   │   ├── geeknote.plugin.zsh
        │   │   └── README.md
        │   ├── gem
        │   │   ├── _gem
        │   │   ├── gem.plugin.zsh
        │   │   └── README.md
        │   ├── genpass
        │   │   ├── genpass-apple
        │   │   ├── genpass-monkey
        │   │   ├── genpass.plugin.zsh
        │   │   ├── genpass-xkcd
        │   │   └── README.md
        │   ├── git
        │   │   ├── git.plugin.zsh
        │   │   └── README.md
        │   ├── git-auto-fetch
        │   │   ├── git-auto-fetch.plugin.zsh
        │   │   └── README.md
        │   ├── git-escape-magic
        │   │   ├── git-escape-magic
        │   │   ├── git-escape-magic.plugin.zsh
        │   │   └── README.md
        │   ├── git-extras
        │   │   ├── git-extras.plugin.zsh
        │   │   └── README.md
        │   ├── gitfast
        │   │   ├── _git
        │   │   ├── git-completion.bash
        │   │   ├── gitfast.plugin.zsh
        │   │   ├── git-prompt.sh
        │   │   ├── README.md
        │   │   └── update
        │   ├── git-flow
        │   │   ├── git-flow.plugin.zsh
        │   │   └── README.md
        │   ├── git-flow-avh
        │   │   ├── git-flow-avh.plugin.zsh
        │   │   └── README.md
        │   ├── github
        │   │   ├── github.plugin.zsh
        │   │   ├── _hub
        │   │   └── README.md
        │   ├── git-hubflow
        │   │   ├── git-hubflow.plugin.zsh
        │   │   └── README.md
        │   ├── gitignore
        │   │   ├── gitignore.plugin.zsh
        │   │   └── README.md
        │   ├── git-lfs
        │   │   ├── git-lfs.plugin.zsh
        │   │   └── README.md
        │   ├── git-prompt
        │   │   ├── git-prompt.plugin.zsh
        │   │   ├── gitstatus.py
        │   │   └── README.md
        │   ├── glassfish
        │   │   ├── _asadmin
        │   │   ├── glassfish.plugin.zsh
        │   │   └── README.md
        │   ├── globalias
        │   │   ├── globalias.plugin.zsh
        │   │   └── README.md
        │   ├── gnu-utils
        │   │   ├── gnu-utils.plugin.zsh
        │   │   └── README.md
        │   ├── go
        │   │   ├── go.plugin.zsh
        │   │   └── README.md
        │   ├── golang
        │   │   ├── golang.plugin.zsh
        │   │   ├── README.md
        │   │   └── templates
        │   │       ├── package.txt
        │   │       └── search.txt
        │   ├── gpg-agent
        │   │   ├── gpg-agent.plugin.zsh
        │   │   └── README.md
        │   ├── gradle
        │   │   ├── _gradle
        │   │   ├── gradle.plugin.zsh
        │   │   └── README.md
        │   ├── grails
        │   │   ├── grails.plugin.zsh
        │   │   └── README.md
        │   ├── grc
        │   │   ├── grc.plugin.zsh
        │   │   └── README.md
        │   ├── grunt
        │   │   ├── grunt.plugin.zsh
        │   │   └── README.md
        │   ├── gulp
        │   │   ├── gulp.plugin.zsh
        │   │   └── README.md
        │   ├── hanami
        │   │   ├── hanami.plugin.zsh
        │   │   └── README.md
        │   ├── helm
        │   │   ├── helm.plugin.zsh
        │   │   └── README.md
        │   ├── heroku
        │   │   ├── heroku.plugin.zsh
        │   │   └── README.md
        │   ├── history
        │   │   ├── history.plugin.zsh
        │   │   └── README.md
        │   ├── history-substring-search
        │   │   ├── history-substring-search.plugin.zsh
        │   │   ├── history-substring-search.zsh
        │   │   ├── README.md
        │   │   └── update-from-upstream.zsh
        │   ├── hitokoto
        │   │   ├── hitokoto.plugin.zsh
        │   │   └── README.md
        │   ├── homestead
        │   │   ├── homestead.plugin.zsh
        │   │   └── README.md
        │   ├── httpie
        │   │   ├── _httpie
        │   │   ├── httpie.plugin.zsh
        │   │   └── README.md
        │   ├── ionic
        │   │   ├── ionic.plugin.zsh
        │   │   └── README.md
        │   ├── ipfs
        │   │   ├── _ipfs
        │   │   ├── LICENSE
        │   │   └── README.md
        │   ├── iterm2
        │   │   ├── iterm2.plugin.zsh
        │   │   └── README.md
        │   ├── jake-node
        │   │   ├── jake-node.plugin.zsh
        │   │   └── README.md
        │   ├── jenv
        │   │   ├── jenv.plugin.zsh
        │   │   └── README.md
        │   ├── jfrog
        │   │   ├── jfrog.plugin.zsh
        │   │   └── README.md
        │   ├── jhbuild
        │   │   ├── jhbuild.plugin.zsh
        │   │   └── README.md
        │   ├── jira
        │   │   ├── _jira
        │   │   ├── jira.plugin.zsh
        │   │   └── README.md
        │   ├── jruby
        │   │   ├── jruby.plugin.zsh
        │   │   └── README.md
        │   ├── jsontools
        │   │   ├── jsontools.plugin.zsh
        │   │   └── README.md
        │   ├── jump
        │   │   ├── jump.plugin.zsh
        │   │   └── README.md
        │   ├── kate
        │   │   ├── kate.plugin.zsh
        │   │   └── README.md
        │   ├── keychain
        │   │   ├── keychain.plugin.zsh
        │   │   └── README.md
        │   ├── kitchen
        │   │   ├── _kitchen
        │   │   └── README.md
        │   ├── knife
        │   │   ├── _knife
        │   │   └── README.md
        │   ├── knife_ssh
        │   │   ├── knife_ssh.plugin.zsh
        │   │   └── README.md
        │   ├── kops
        │   │   ├── kops.plugin.zsh
        │   │   └── README.md
        │   ├── kubectl
        │   │   ├── kubectl.plugin.zsh
        │   │   └── README.md
        │   ├── kube-ps1
        │   │   ├── kube-ps1.plugin.zsh
        │   │   └── README.md
        │   ├── lando
        │   │   ├── lando.plugin.zsh
        │   │   ├── LICENSE
        │   │   └── README.md
        │   ├── laravel
        │   │   ├── _artisan
        │   │   ├── laravel.plugin.zsh
        │   │   └── README.md
        │   ├── laravel4
        │   │   ├── laravel4.plugin.zsh
        │   │   └── README.md
        │   ├── laravel5
        │   │   ├── laravel5.plugin.zsh
        │   │   └── README.md
        │   ├── last-working-dir
        │   │   ├── last-working-dir.plugin.zsh
        │   │   └── README.md
        │   ├── lein
        │   │   ├── _lein
        │   │   └── README.md
        │   ├── lighthouse
        │   │   ├── lighthouse.plugin.zsh
        │   │   └── README.md
        │   ├── lol
        │   │   ├── lol.plugin.zsh
        │   │   └── README.md
        │   ├── lxd
        │   │   ├── lxd.plugin.zsh
        │   │   └── README.md
        │   ├── macports
        │   │   ├── macports.plugin.zsh
        │   │   ├── _port
        │   │   └── README.md
        │   ├── magic-enter
        │   │   ├── magic-enter.plugin.zsh
        │   │   └── README.md
        │   ├── man
        │   │   ├── man.plugin.zsh
        │   │   └── README.md
        │   ├── marked2
        │   │   ├── marked2.plugin.zsh
        │   │   └── README.md
        │   ├── mercurial
        │   │   ├── mercurial.plugin.zsh
        │   │   └── README.md
        │   ├── meteor
        │   │   ├── _meteor
        │   │   ├── meteor.plugin.zsh
        │   │   └── README.md
        │   ├── microk8s
        │   │   ├── microk8s.plugin.zsh
        │   │   └── README.md
        │   ├── minikube
        │   │   ├── minikube.plugin.zsh
        │   │   └── README.md
        │   ├── mix
        │   │   ├── _mix
        │   │   └── README.md
        │   ├── mix-fast
        │   │   ├── mix-fast.plugin.zsh
        │   │   └── README.md
        │   ├── mosh
        │   │   ├── mosh.plugin.zsh
        │   │   └── README.md
        │   ├── mvn
        │   │   ├── mvn.plugin.zsh
        │   │   └── README.md
        │   ├── mysql-macports
        │   │   ├── mysql-macports.plugin.zsh
        │   │   └── README.md
        │   ├── n98-magerun
        │   │   ├── n98-magerun.plugin.zsh
        │   │   └── README.md
        │   ├── nanoc
        │   │   ├── _nanoc
        │   │   ├── nanoc.plugin.zsh
        │   │   └── README.md
        │   ├── ng
        │   │   ├── ng.plugin.zsh
        │   │   └── README.md
        │   ├── nmap
        │   │   ├── nmap.plugin.zsh
        │   │   └── README.md
        │   ├── node
        │   │   ├── node.plugin.zsh
        │   │   └── README.md
        │   ├── nomad
        │   │   ├── _nomad
        │   │   └── README.md
        │   ├── npm
        │   │   ├── npm.plugin.zsh
        │   │   └── README.md
        │   ├── npx
        │   │   ├── npx.plugin.zsh
        │   │   └── README.md
        │   ├── nvm
        │   │   ├── _nvm
        │   │   ├── nvm.plugin.zsh
        │   │   └── README.md
        │   ├── oc
        │   │   ├── oc.plugin.zsh
        │   │   └── README.md
        │   ├── osx
        │   │   ├── music
        │   │   ├── osx.plugin.zsh
        │   │   ├── README.md
        │   │   ├── _security
        │   │   └── spotify
        │   ├── otp
        │   │   ├── otp.plugin.zsh
        │   │   └── README.md
        │   ├── pass
        │   │   ├── _pass
        │   │   └── README.md
        │   ├── paver
        │   │   ├── paver.plugin.zsh
        │   │   └── README.md
        │   ├── pep8
        │   │   ├── _pep8
        │   │   └── README.md
        │   ├── percol
        │   │   ├── percol.plugin.zsh
        │   │   └── README.md
        │   ├── per-directory-history
        │   │   ├── per-directory-history.plugin.zsh -> per-directory-history.zsh
        │   │   ├── per-directory-history.zsh
        │   │   └── README.md
        │   ├── perl
        │   │   ├── perl.plugin.zsh
        │   │   └── README.md
        │   ├── perms
        │   │   ├── perms.plugin.zsh
        │   │   └── README.md
        │   ├── phing
        │   │   ├── phing.plugin.zsh
        │   │   └── README.md
        │   ├── pip
        │   │   ├── _pip
        │   │   ├── pip.plugin.zsh
        │   │   └── README.md
        │   ├── pipenv
        │   │   ├── pipenv.plugin.zsh
        │   │   └── README.md
        │   ├── pj
        │   │   ├── pj.plugin.zsh
        │   │   └── README.md
        │   ├── please
        │   │   ├── please.plugin.zsh
        │   │   └── README.md
        │   ├── pod
        │   │   ├── _pod
        │   │   └── README.md
        │   ├── postgres
        │   │   ├── postgres.plugin.zsh
        │   │   └── README.md
        │   ├── pow
        │   │   ├── pow.plugin.zsh
        │   │   └── README.md
        │   ├── powder
        │   │   ├── _powder
        │   │   └── README.md
        │   ├── powify
        │   │   ├── _powify
        │   │   └── README.md
        │   ├── profiles
        │   │   ├── profiles.plugin.zsh
        │   │   └── README.md
        │   ├── pyenv
        │   │   ├── pyenv.plugin.zsh
        │   │   └── README.md
        │   ├── pylint
        │   │   ├── _pylint
        │   │   ├── pylint.plugin.zsh
        │   │   └── README.md
        │   ├── python
        │   │   ├── python.plugin.zsh
        │   │   └── README.md
        │   ├── rails
        │   │   ├── _rails
        │   │   ├── rails.plugin.zsh
        │   │   └── README.md
        │   ├── rake
        │   │   ├── rake.plugin.zsh
        │   │   └── README.md
        │   ├── rake-fast
        │   │   ├── rake-fast.plugin.zsh
        │   │   └── README.md
        │   ├── rand-quote
        │   │   ├── rand-quote.plugin.zsh
        │   │   └── README.md
        │   ├── rbenv
        │   │   ├── rbenv.plugin.zsh
        │   │   └── README.md
        │   ├── rbfu
        │   │   ├── rbfu.plugin.zsh
        │   │   └── README.md
        │   ├── react-native
        │   │   ├── _react-native
        │   │   ├── react-native.plugin.zsh
        │   │   └── README.md
        │   ├── rebar
        │   │   ├── README.md
        │   │   └── _rebar
        │   ├── redis-cli
        │   │   ├── README.md
        │   │   └── _redis-cli
        │   ├── repo
        │   │   ├── README.md
        │   │   ├── _repo
        │   │   └── repo.plugin.zsh
        │   ├── ripgrep
        │   │   ├── README.md
        │   │   └── _ripgrep
        │   ├── ros
        │   │   ├── README.md
        │   │   └── _ros
        │   ├── rsync
        │   │   ├── README.md
        │   │   └── rsync.plugin.zsh
        │   ├── ruby
        │   │   ├── README.md
        │   │   └── ruby.plugin.zsh
        │   ├── rust
        │   │   ├── README.md
        │   │   └── _rust
        │   ├── rustup
        │   │   ├── README.md
        │   │   └── _rustup
        │   ├── rvm
        │   │   ├── README.md
        │   │   └── rvm.plugin.zsh
        │   ├── safe-paste
        │   │   ├── README.md
        │   │   └── safe-paste.plugin.zsh
        │   ├── salt
        │   │   ├── README.md
        │   │   └── _salt
        │   ├── sbt
        │   │   ├── README.md
        │   │   ├── _sbt
        │   │   └── sbt.plugin.zsh
        │   ├── scala
        │   │   ├── README.md
        │   │   └── _scala
        │   ├── scd
        │   │   ├── README.md
        │   │   ├── _scd
        │   │   ├── scd
        │   │   └── scd.plugin.zsh
        │   ├── screen
        │   │   ├── README.md
        │   │   └── screen.plugin.zsh
        │   ├── scw
        │   │   ├── README.md
        │   │   └── _scw
        │   ├── sdk
        │   │   ├── README.md
        │   │   └── sdk.plugin.zsh
        │   ├── sfdx
        │   │   ├── README.md
        │   │   └── _sfdx
        │   ├── sfffe
        │   │   ├── README.md
        │   │   └── sfffe.plugin.zsh
        │   ├── shell-proxy
        │   │   ├── proxy.py
        │   │   ├── README.md
        │   │   ├── shell-proxy.plugin.zsh
        │   │   ├── ssh-agent.py
        │   │   └── ssh-proxy.py
        │   ├── shrink-path
        │   │   ├── README.md
        │   │   └── shrink-path.plugin.zsh
        │   ├── singlechar
        │   │   ├── README.md
        │   │   └── singlechar.plugin.zsh
        │   ├── spring
        │   │   ├── README.md
        │   │   └── _spring
        │   ├── sprunge
        │   │   ├── README.md
        │   │   └── sprunge.plugin.zsh
        │   ├── ssh-agent
        │   │   ├── README.md
        │   │   └── ssh-agent.plugin.zsh
        │   ├── stack
        │   │   ├── README.md
        │   │   └── stack.plugin.zsh
        │   ├── sublime
        │   │   ├── README.md
        │   │   └── sublime.plugin.zsh
        │   ├── sublime-merge
        │   │   ├── README.md
        │   │   └── sublime-merge.plugin.zsh
        │   ├── sudo
        │   │   ├── README.md
        │   │   └── sudo.plugin.zsh
        │   ├── supervisor
        │   │   ├── README.md
        │   │   ├── _supervisorctl
        │   │   ├── _supervisord
        │   │   └── supervisor.plugin.zsh
        │   ├── suse
        │   │   ├── README.md
        │   │   └── suse.plugin.zsh
        │   ├── svcat
        │   │   ├── README.md
        │   │   └── svcat.plugin.zsh
        │   ├── svn
        │   │   ├── README.md
        │   │   └── svn.plugin.zsh
        │   ├── svn-fast-info
        │   │   ├── README.md
        │   │   └── svn-fast-info.plugin.zsh
        │   ├── swiftpm
        │   │   ├── README.md
        │   │   ├── _swift
        │   │   └── swiftpm.plugin.zsh
        │   ├── symfony
        │   │   ├── README.md
        │   │   └── symfony.plugin.zsh
        │   ├── symfony2
        │   │   ├── README.md
        │   │   └── symfony2.plugin.zsh
        │   ├── systemadmin
        │   │   ├── README.md
        │   │   └── systemadmin.plugin.zsh
        │   ├── systemd
        │   │   ├── README.md
        │   │   └── systemd.plugin.zsh
        │   ├── taskwarrior
        │   │   ├── README.md
        │   │   ├── _task
        │   │   └── taskwarrior.plugin.zsh
        │   ├── terminitor
        │   │   ├── README.md
        │   │   └── _terminitor
        │   ├── term_tab
        │   │   ├── README
        │   │   └── term_tab.plugin.zsh
        │   ├── terraform
        │   │   ├── README.md
        │   │   ├── _terraform
        │   │   └── terraform.plugin.zsh
        │   ├── textastic
        │   │   ├── README.md
        │   │   └── textastic.plugin.zsh
        │   ├── textmate
        │   │   ├── README.md
        │   │   └── textmate.plugin.zsh
        │   ├── thefuck
        │   │   ├── README.md
        │   │   └── thefuck.plugin.zsh
        │   ├── themes
        │   │   ├── README.md
        │   │   └── themes.plugin.zsh
        │   ├── thor
        │   │   ├── README.md
        │   │   └── _thor
        │   ├── tig
        │   │   ├── README.md
        │   │   └── tig.plugin.zsh
        │   ├── timer
        │   │   ├── README.md
        │   │   └── timer.plugin.zsh
        │   ├── tmux
        │   │   ├── README.md
        │   │   ├── tmux.extra.conf
        │   │   ├── tmux.only.conf
        │   │   └── tmux.plugin.zsh
        │   ├── tmux-cssh
        │   │   ├── README.md
        │   │   └── _tmux-cssh
        │   ├── tmuxinator
        │   │   ├── README.md
        │   │   ├── _tmuxinator
        │   │   └── tmuxinator.plugin.zsh
        │   ├── torrent
        │   │   ├── README.md
        │   │   └── torrent.plugin.zsh
        │   ├── transfer
        │   │   ├── README.md
        │   │   └── transfer.plugin.zsh
        │   ├── tugboat
        │   │   ├── README.md
        │   │   └── _tugboat
        │   ├── ubuntu
        │   │   ├── README.md
        │   │   └── ubuntu.plugin.zsh
        │   ├── ufw
        │   │   ├── README.md
        │   │   └── _ufw
        │   ├── universalarchive
        │   │   ├── README.md
        │   │   ├── _universalarchive
        │   │   └── universalarchive.plugin.zsh
        │   ├── urltools
        │   │   ├── README.md
        │   │   └── urltools.plugin.zsh
        │   ├── vagrant
        │   │   ├── README.md
        │   │   ├── _vagrant
        │   │   └── vagrant.plugin.zsh
        │   ├── vagrant-prompt
        │   │   ├── README.md
        │   │   └── vagrant-prompt.plugin.zsh
        │   ├── vault
        │   │   ├── README.md
        │   │   └── _vault
        │   ├── vim-interaction
        │   │   ├── README.md
        │   │   └── vim-interaction.plugin.zsh
        │   ├── vi-mode
        │   │   ├── README.md
        │   │   └── vi-mode.plugin.zsh
        │   ├── virtualenv
        │   │   ├── README.md
        │   │   └── virtualenv.plugin.zsh
        │   ├── virtualenvwrapper
        │   │   ├── README.md
        │   │   └── virtualenvwrapper.plugin.zsh
        │   ├── vscode
        │   │   ├── README.md
        │   │   └── vscode.plugin.zsh
        │   ├── vundle
        │   │   ├── README.md
        │   │   └── vundle.plugin.zsh
        │   ├── wakeonlan
        │   │   ├── README.md
        │   │   ├── _wake
        │   │   └── wakeonlan.plugin.zsh
        │   ├── wd
        │   │   ├── LICENSE
        │   │   ├── README.md
        │   │   ├── wd.plugin.zsh
        │   │   ├── _wd.sh
        │   │   └── wd.sh
        │   ├── web-search
        │   │   ├── README.md
        │   │   └── web-search.plugin.zsh
        │   ├── wp-cli
        │   │   ├── README.md
        │   │   └── wp-cli.plugin.zsh
        │   ├── xcode
        │   │   ├── README.md
        │   │   ├── xcode.plugin.zsh
        │   │   └── _xcselv
        │   ├── yarn
        │   │   ├── README.md
        │   │   ├── _yarn
        │   │   └── yarn.plugin.zsh
        │   ├── yii
        │   │   ├── README.md
        │   │   └── yii.plugin.zsh
        │   ├── yii2
        │   │   ├── README.md
        │   │   └── yii2.plugin.zsh
        │   ├── yum
        │   │   ├── README.md
        │   │   └── yum.plugin.zsh
        │   ├── z
        │   │   ├── Makefile
        │   │   ├── README
        │   │   ├── README.md
        │   │   ├── z.1
        │   │   ├── z.plugin.zsh
        │   │   └── z.sh
        │   ├── zbell
        │   │   ├── README.md
        │   │   └── zbell.plugin.zsh
        │   ├── zeus
        │   │   ├── README.md
        │   │   ├── _zeus
        │   │   └── zeus.plugin.zsh
        │   ├── zsh-interactive-cd
        │   │   ├── README.md
        │   │   └── zsh-interactive-cd.plugin.zsh
        │   ├── zsh-navigation-tools
        │   │   ├── LICENSE
        │   │   ├── Makefile
        │   │   ├── n-aliases
        │   │   ├── n-cd
        │   │   ├── n-env
        │   │   ├── NEWS
        │   │   ├── n-functions
        │   │   ├── n-help
        │   │   ├── n-history
        │   │   ├── _n-kill
        │   │   ├── n-kill
        │   │   ├── n-list
        │   │   ├── n-list-draw
        │   │   ├── n-list-input
        │   │   ├── n-options
        │   │   ├── n-panelize
        │   │   ├── README.md
        │   │   ├── znt-cd-widget
        │   │   ├── znt-history-widget
        │   │   ├── znt-kill-widget
        │   │   ├── znt-tmux.zsh
        │   │   ├── znt-usetty-wrapper
        │   │   └── zsh-navigation-tools.plugin.zsh
        │   └── zsh_reload
        │       ├── README.md
        │       └── zsh_reload.plugin.zsh
        ├── README.md
        ├── templates
        │   └── zshrc.zsh-template
        ├── themes
        │   ├── 3den.zsh-theme
        │   ├── adben.zsh-theme
        │   ├── af-magic.zsh-theme
        │   ├── afowler.zsh-theme
        │   ├── agnoster.zsh-theme
        │   ├── alanpeabody.zsh-theme
        │   ├── amuse.zsh-theme
        │   ├── apple.zsh-theme
        │   ├── arrow.zsh-theme
        │   ├── aussiegeek.zsh-theme
        │   ├── avit.zsh-theme
        │   ├── awesomepanda.zsh-theme
        │   ├── bira.zsh-theme
        │   ├── blinks.zsh-theme
        │   ├── bureau.zsh-theme
        │   ├── candy-kingdom.zsh-theme
        │   ├── candy.zsh-theme
        │   ├── clean.zsh-theme
        │   ├── cloud.zsh-theme
        │   ├── crcandy.zsh-theme
        │   ├── crunch.zsh-theme
        │   ├── cypher.zsh-theme
        │   ├── dallas.zsh-theme
        │   ├── darkblood.zsh-theme
        │   ├── daveverwer.zsh-theme
        │   ├── dieter.zsh-theme
        │   ├── dogenpunk.zsh-theme
        │   ├── dpoggi.zsh-theme
        │   ├── dstufft.zsh-theme
        │   ├── dst.zsh-theme
        │   ├── duellj.zsh-theme
        │   ├── eastwood.zsh-theme
        │   ├── edvardm.zsh-theme
        │   ├── emotty.zsh-theme
        │   ├── essembeh.zsh-theme
        │   ├── evan.zsh-theme
        │   ├── fino-time.zsh-theme
        │   ├── fino.zsh-theme
        │   ├── fishy.zsh-theme
        │   ├── flazz.zsh-theme
        │   ├── fletcherm.zsh-theme
        │   ├── fox.zsh-theme
        │   ├── frisk.zsh-theme
        │   ├── frontcube.zsh-theme
        │   ├── funky.zsh-theme
        │   ├── fwalch.zsh-theme
        │   ├── gallifrey.zsh-theme
        │   ├── gallois.zsh-theme
        │   ├── garyblessington.zsh-theme
        │   ├── gentoo.zsh-theme
        │   ├── geoffgarside.zsh-theme
        │   ├── gianu.zsh-theme
        │   ├── gnzh.zsh-theme
        │   ├── gozilla.zsh-theme
        │   ├── half-life.zsh-theme
        │   ├── humza.zsh-theme
        │   ├── imajes.zsh-theme
        │   ├── intheloop.zsh-theme
        │   ├── itchy.zsh-theme
        │   ├── jaischeema.zsh-theme
        │   ├── jbergantine.zsh-theme
        │   ├── jispwoso.zsh-theme
        │   ├── jnrowe.zsh-theme
        │   ├── jonathan.zsh-theme
        │   ├── josh.zsh-theme
        │   ├── jreese.zsh-theme
        │   ├── jtriley.zsh-theme
        │   ├── juanghurtado.zsh-theme
        │   ├── junkfood.zsh-theme
        │   ├── kafeitu.zsh-theme
        │   ├── kardan.zsh-theme
        │   ├── kennethreitz.zsh-theme
        │   ├── kiwi.zsh-theme
        │   ├── kolo.zsh-theme
        │   ├── kphoen.zsh-theme
        │   ├── lambda.zsh-theme
        │   ├── linuxonly.zsh-theme
        │   ├── lukerandall.zsh-theme
        │   ├── macovsky-ruby.zsh-theme -> macovsky.zsh-theme
        │   ├── macovsky.zsh-theme
        │   ├── maran.zsh-theme
        │   ├── mgutz.zsh-theme
        │   ├── mh.zsh-theme
        │   ├── michelebologna.zsh-theme
        │   ├── mikeh.zsh-theme
        │   ├── miloshadzic.zsh-theme
        │   ├── minimal.zsh-theme
        │   ├── mira.zsh-theme
        │   ├── mlh.zsh-theme
        │   ├── mortalscumbag.zsh-theme
        │   ├── mrtazz.zsh-theme
        │   ├── murilasso.zsh-theme
        │   ├── muse.zsh-theme
        │   ├── nanotech.zsh-theme
        │   ├── nebirhos.zsh-theme
        │   ├── nicoulaj.zsh-theme
        │   ├── norm.zsh-theme
        │   ├── obraun.zsh-theme
        │   ├── peepcode.zsh-theme
        │   ├── philips.zsh-theme
        │   ├── pmcgee.zsh-theme
        │   ├── pygmalion-virtualenv.zsh-theme
        │   ├── pygmalion.zsh-theme
        │   ├── random.zsh-theme
        │   ├── re5et.zsh-theme
        │   ├── refined.zsh-theme
        │   ├── rgm.zsh-theme
        │   ├── risto.zsh-theme
        │   ├── rixius.zsh-theme
        │   ├── rkj-repos.zsh-theme
        │   ├── rkj.zsh-theme
        │   ├── robbyrussell.zsh-theme
        │   ├── sammy.zsh-theme
        │   ├── simonoff.zsh-theme
        │   ├── simple.zsh-theme
        │   ├── skaro.zsh-theme
        │   ├── smt.zsh-theme
        │   ├── Soliah.zsh-theme
        │   ├── sonicradish.zsh-theme
        │   ├── sorin.zsh-theme
        │   ├── sporty_256.zsh-theme
        │   ├── steeef.zsh-theme
        │   ├── strug.zsh-theme
        │   ├── sunaku.zsh-theme
        │   ├── sunrise.zsh-theme
        │   ├── superjarin.zsh-theme
        │   ├── suvash.zsh-theme
        │   ├── takashiyoshida.zsh-theme
        │   ├── terminalparty.zsh-theme
        │   ├── theunraveler.zsh-theme
        │   ├── tjkirch_mod.zsh-theme
        │   ├── tjkirch.zsh-theme
        │   ├── tonotdo.zsh-theme
        │   ├── trapd00r.zsh-theme
        │   ├── wedisagree.zsh-theme
        │   ├── wezm+.zsh-theme
        │   ├── wezm.zsh-theme
        │   ├── wuffers.zsh-theme
        │   ├── xiong-chiamiov-plus.zsh-theme
        │   ├── xiong-chiamiov.zsh-theme
        │   ├── ys.zsh-theme
        │   └── zhann.zsh-theme
        └── tools
            ├── changelog.sh
            ├── check_for_upgrade.sh
            ├── install.sh
            ├── require_tool.sh
            ├── theme_chooser.sh
            ├── uninstall.sh
            └── upgrade.sh

304 directories, 864 files

```
