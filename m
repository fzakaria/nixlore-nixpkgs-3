From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXLive pygmentex package has a Python 2 script that does not work
Date: Sun, 08 Nov 2015 13:19:29 +0000
Message-ID: <10885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10885
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have installed the TeXLive `pygmentex` package on my system, but its binary script `pygmentex.py` fails to run because:
- its directory is not found in `$PATH`
- it does not have an explicitly dependency on `python2`
- it does not have an explicitly dependency on `pygments`
- the `pygments` module for Python 2 cannot be found.

Please fix this issues so that the script can be run.

(Maybe @vcunat  can take a look at this.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10885
