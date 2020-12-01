From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python37Packages.tox not working
Date: Tue, 01 Dec 2020 12:48:37 +0000
Message-ID: <84353.c736530841@nixpkgs.nixlore.dev>
In-Reply-To: <84353@nixpkgs.nixlore.dev>
References: <84353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84353#issuecomment-736530841
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works on release-20.09 and master. Closing.

```
$ nix-shell -p python37Packages.tox --run 'tox --version' -I nixpkgs=$PWD
3.19.0 imported from /nix/store/v1cddil55g5nmwfs9hijpdfmlbsimvg4-python3.7-tox-3.19.0/lib/python3.7/site-packages/tox/__init__.py
```

(Also tested the default (python3Packages) and that works too.)
