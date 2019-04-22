From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: 1.9.0-beta -> 2.0.5-beta (fixes build)
Date: Mon, 22 Apr 2019 22:03:56 +0000
Message-ID: <59933.c485568383@nixpkgs.nixlore.dev>
In-Reply-To: <59933@nixpkgs.nixlore.dev>
References: <59933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59933#issuecomment-485568383
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I run it:
```
$ result/bin/appleseed.studio
2019-04-22T22:02:58.987150Z <001>    42 MB info    | PYTHONHOME environment variable not set or empty: embedded Python interpreter will use Python installation expected to exist in /nix/store/d31ndn4nwmh1aw8pamizjin1q90v6bn2-appleseed-2.0.5-beta.
ImportError: No module named site
```
You should probably wrap it with python somehow.
