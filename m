From: "nico202" <nico202@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] papis: init at 0.5.2 + dependencies
Date: Fri, 09 Feb 2018 14:35:44 +0000
Message-ID: <34761.c364450482@nixpkgs.nixlore.dev>
In-Reply-To: <34761@nixpkgs.nixlore.dev>
References: <34761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34761#issuecomment-364450482
X-GitHub-Login: nico202
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nox is failing, but even the following command fails on unstable
```
nix-build -A python27Packages.graphite_pager -A fava -A python36Packages.python_magic -A diffoscope -A python27Packages.thumbor -A python27Packages.alot -A python27Packages.python_magic -A alot -A beancount -A python36Packages.relatorio -A s3cmd
```

do we need to ask maintainers to fix the packages?
