From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Wed, 04 Sep 2019 01:01:02 +0000
Message-ID: <65397.c527696239@nixpkgs.nixlore.dev>
In-Reply-To: <65397@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#issuecomment-527696239
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
* remove `dataDir` parameter from sympa package
* convert sympa package to using `perl.withPackages`
* make unix user and group not configurable
* bring back forking `spawn-fcgi` with configurable number of children
* add `settingsFile` config option that allows you to customize files under `/var/lib/sympa` in a way similar to `environment.etc`

@aanderse @Infinisil @Scriptkiddi PTAL & please advise how to proceed with this pull request.
