From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos timezone: set /etc/timezone which is needed by python
Date: Tue, 29 Mar 2016 11:03:16 +0000
Message-ID: <14285.c202832454@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285#issuecomment-202832454
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Where exactly does Python use `/etc/timezone`? Grepping the Python 2 sources didn't turn up anything, and Python seems to detect my timezone fine:

```
>>> import time
>>> print time.tzname
('CET', 'CEST')
```
