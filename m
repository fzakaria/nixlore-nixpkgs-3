From: "MostAwesomeDude" <MostAwesomeDude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Z3 Python bindings should have a Python 3 variant
Date: Tue, 26 Jun 2018 03:41:14 +0000
Message-ID: <42603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42603
X-GitHub-Login: MostAwesomeDude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Placeholder for @thoughtpolice, mostly. We chatted on IRC about how there isn't a `python3Packages.z3-solver` and how Z3 bindings should be arranged.

> It's possible things might not work out this cleanly; but IIRC, Python's Z3 bindings use a separate libz3_python.so that's linked to libz3.so, and the python FFI code basically just talks to the public API. I don't think it digs into anything very deep. So I think it should be possible to just build the bindings, once against python3Packages and once against python2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42603
