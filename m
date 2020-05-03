From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pillow: 6.2.1 -> 7.1.2
Date: Sun, 03 May 2020 18:38:58 +0000
Message-ID: <77714.r404645765@nixpkgs.nixlore.dev>
In-Reply-To: <77714@nixpkgs.nixlore.dev>
References: <77714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77714#pullrequestreview-404645765
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
uilder for '/nix/store/lisajl85s6gw36gc74lxzgvlqmwmdi82-python3.7-Pillow-7.1.2.drv' failed with exit code 1; last 10 log lines:
  --- WEBPMUX support available
  *** XCB (X protocol) support not available
  --------------------------------------------------------------------
  To add a missing option, make sure you have the required
  library and headers.
  See https://pillow.readthedocs.io/en/latest/installation.html#building-from-source

  To check the build, run the selftest.py script.

  error: cannot identify image file <_io.BytesIO object at 0x7fff5c26d5f0>
```
