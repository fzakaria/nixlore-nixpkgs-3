From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: angr
Date: Thu, 14 Nov 2019 16:43:29 +0000
Message-ID: <67413.c553973408@nixpkgs.nixlore.dev>
In-Reply-To: <67413@nixpkgs.nixlore.dev>
References: <67413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67413#issuecomment-553973408
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-shell -p python3Packages.virtualenv
$ virtualenv venv
$ source venv/bin/activate
$ pip install angr
```
