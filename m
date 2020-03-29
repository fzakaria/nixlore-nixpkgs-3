From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python27Packages.application: 2.7.0 -> 2.8.0 and fix build; python27Packages.python-otr: mark as broken
Date: Sun, 29 Mar 2020 22:30:18 +0000
Message-ID: <83720.c605711982@nixpkgs.nixlore.dev>
In-Reply-To: <83720@nixpkgs.nixlore.dev>
References: <83720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83720#issuecomment-605711982
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
2 package updated:
python2.7-python-application (2.7.0 → 2.8.0) python2.7-python-otr

1 package failed to build:
python27Packages.python-otr

1 package built:
python27Packages.application
```
Note that `python-otr` is the package I'm trying to fix for ZHF, but without this PR I can't fetch and build its dependencies.
