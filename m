From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pylint-plugin-utils: init at 0.6
Date: Thu, 09 Jan 2020 20:28:12 +0000
Message-ID: <77391.r340794160@nixpkgs.nixlore.dev>
In-Reply-To: <77391@nixpkgs.nixlore.dev>
References: <77391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77391#pullrequestreview-340794160
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

diff LGTM
commits LGTM
has tests :+1: (even if trivial:
```
$ cat tests.py
import pylint_plugin_utils
```
)

```
[4 built, 25 copied (17.9 MiB), 4.8 MiB DL]
https://github.com/NixOS/nixpkgs/pull/77391
2 package were built:
python37Packages.pylint-plugin-utils python38Packages.pylint-plugin-utils
```

Ironic that this has so little tests and is under the PyCQA org, seeing as their mission statement is `Organization for code quality tools (and plugins) for the Python programming language`

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
