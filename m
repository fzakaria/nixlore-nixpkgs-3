From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pitz: new package
Date: Wed, 27 Mar 2013 22:19:00 +0000
Message-ID: <418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pitz is a distributed bug tracker, inspired by ditz.

(The clepy python module is also added, it is a dependency of pitz.)

TODO: pitz has a pitz-shell utility that depends on ipython, but when I
enabled it it raised an exception. I think it depends on an old IPython
version:

  from IPython.Shell import IPShellEmbed
  ImportError: No module named Shell

pitz-shell is not the primary interface, it is not critical to have it
working.

There are not many distributed bug trackers out there, so I hope that
adding pitz to nixpkgs may inspire people to support pitz (or similar
software).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/418
base-commit: 65057975c82608b22aeb8701a151a6b7adf332ef
