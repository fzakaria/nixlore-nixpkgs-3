From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] zsh-history: init at unstable-2019-08-29
Date: Wed, 16 Oct 2019 03:10:39 +0000
Message-ID: <67670.c542490951@nixpkgs.nixlore.dev>
In-Reply-To: <67670@nixpkgs.nixlore.dev>
References: <67670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67670#issuecomment-542490951
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried to build from master and I get:
```
building
go: finding github.com/BurntSushi/toml v0.3.0
go: finding github.com/Songmu/go-ltsv v0.0.0-20160713011217-15982a68f758
go: finding github.com/b4b4r07/go-ask v0.0.0-20170613063323-51df57094104
go: finding github.com/b4b4r07/go-colon v0.0.0-20170422170013-bc5ae99f1c2b
go: finding github.com/b4b4r07/go-pathshorten v0.0.0-20170605152316-b07af83744ea
go: finding github.com/briandowns/spinner v0.0.0-20170404174923-fb621c2fd72f
go: finding github.com/davecgh/go-spew v1.1.1
go: finding github.com/dustin/go-humanize v0.0.0-20151125214831-8929fe90cee4
go: finding github.com/fatih/color v1.4.1
go: finding github.com/golang/protobuf v0.0.0-20170601230230-5a0f697c9ed9
go: finding github.com/google/go-github v0.0.0-20170512175250-4a42a1def4af
go: finding github.com/google/go-querystring v0.0.0-20170111101155-53e6ce116135
go: finding github.com/inconshreveable/mousetrap v1.0.0
go: finding github.com/kballard/go-shellquote v0.0.0-20150810074751-d8ec1a69a250
go: finding github.com/kr/pretty v0.1.0
go: finding github.com/kr/pty v1.1.1
go: finding github.com/kr/text v0.1.0
go: finding github.com/mattn/go-colorable v0.0.0-20170327083344-ded68f7a9561
go: finding github.com/mattn/go-isatty v0.0.2
go: finding github.com/mattn/go-pipeline v0.0.0-20160420152404-4861b26ff5ba
go: finding github.com/mattn/go-shellwords v1.0.3
go: finding github.com/pelletier/go-buffruneio v0.2.0
go: finding github.com/pelletier/go-toml v0.0.0-20170321141048-25e50242f65c
go: finding github.com/spf13/cobra v0.0.0-20170514125104-51b7cf57e102
go: finding github.com/spf13/pflag v1.0.0
go: finding golang.org/x/crypto v0.0.0-20170512130425-ab89591268e0
go: finding golang.org/x/net v0.0.0-20170513003010-84f0e6f92b10
go: finding golang.org/x/oauth2 v0.0.0-20170510215623-ad516a297a9f
go: finding golang.org/x/sync v0.0.0-20190911185100-cd5d95a43a6e
go: finding golang.org/x/sys v0.0.0-20160717071931-a646d33e2ee3
go: finding google.golang.org/appengine v1.0.0
installing
hash mismatch in fixed-output derivation '/nix/store/d8yh00dbi9s5hcqgz0akmmn5pvv3j4z5-zsh-history-2019-10-07-go-modules':
  wanted: sha256-gtidlixAYrHY2CkMJRKI4LUKRg0esUE4PfVY/wxaIDg=
  got:    sha256-IGQI9Z1HANu/sIbv7Gnc/BGoDTRVnD6WoUuvWV6J8W4=
```
can
