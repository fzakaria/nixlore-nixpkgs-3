From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pipenv doesn't propagate packages like pip
Date: Thu, 26 Apr 2018 14:49:08 +0000
Message-ID: <33713.c384668532@nixpkgs.nixlore.dev>
In-Reply-To: <33713@nixpkgs.nixlore.dev>
References: <33713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33713#issuecomment-384668532
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this still happen? I can't reproduce this specific error, but am instead getting
```
Creating a Pipfile for this project…
Installing numpy…
⠼
Error:  An error occurred while installing numpy!
Traceback (most recent call last):
  File "/home/das-g/.local/share/virtualenvs/tmp.btSs5gvz0u-HGofKOag/bin/pip", line 7, in <module>
    from pip._internal import main
ModuleNotFoundError: No module named 'pip._internal'
```
(See #39558)
