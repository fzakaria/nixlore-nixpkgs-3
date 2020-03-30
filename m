From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.subunit: fix build and add tests
Date: Mon, 30 Mar 2020 23:29:13 +0000
Message-ID: <83813.c606305320@nixpkgs.nixlore.dev>
In-Reply-To: <83813@nixpkgs.nixlore.dev>
References: <83813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83813#issuecomment-606305320
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there were all previously broken:
```
https://github.com/NixOS/nixpkgs/pull/83813
13 package marked as broken and skipped:
python27Packages.jenkinsapi python27Packages.pyunbound python27Packages.suds python27Packages.zerobin python37Packages.jenkinsapi python37Packages.mozcrash python37Packages.mozdevice python37Packages.pyunbound python38Packages.jenkinsapi python38Packages.mozcrash python38Packages.mozdevice python38Packages.pyalgotrade python38Packages.pyunbound

2 package failed to build:
ape python37Packages.sunpy

56 package built:
buildbot buildbot-full buildbot-ui home-assistant home-assistant-cli jenkins-job-builder lexicon python27Packages.favicon python27Packages.fitbit python27Packages.geoip2 python27Packages.jenkins-job-builder python27Packages.mox3 python27Packages.packet-python python27Packages.python-jenkins python27Packages.requests-mock python27Packages.rxv python27Packages.sopel python27Packages.sqlalchemy_migrate python27Packages.subunit python27Packages.testrepository python27Packages.zeep python37Packages.denonavr python37Packages.favicon python37Packages.fitbit python37Packages.geoip2 python37Packages.mox3 python37Packages.packet-python python37Packages.pyairvisual python37Packages.python-jenkins python37Packages.requests-mock python37Packages.rxv python37Packages.sopel python37Packages.sqlalchemy_migrate python37Packages.subunit python37Packages.testrepository python37Packages.zeep python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.denonavr python38Packages.favicon python38Packages.fitbit python38Packages.geoip2 python38Packages.jenkins-job-builder python38Packages.mox3 python38Packages.packet-python python38Packages.pyairvisual python38Packages.python-jenkins python38Packages.requests-mock python38Packages.rxv python38Packages.sopel python38Packages.sqlalchemy_migrate python38Packages.subunit python38Packages.testrepository pytrainer streamlink
```

going to merge in 24hrs if there's no objections
