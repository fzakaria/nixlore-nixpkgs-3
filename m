From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rdflib does not seem to support python3
Date: Fri, 02 May 2014 14:58:07 +0000
Message-ID: <2472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2472
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using python3Packages.rdflib as build input:
```
building path(s) `/nix/store/rli34m26lhlq9dga6cnjzvsspjf08ghm-python3.3-rdflib-3.0.0'
[pbuilding /nix/store/rli34m26lhlq9dga6cnjzvsspjf08ghm-python3.3-rdflib-3.0.0
[punpacking sources
[3punpacking source archive /nix/store/hhpy5anqf6s2pi7l6jwjr2m195i4hyk7-rdflib-3.0.0.tar.gz
[qsource root is rdflib-3.0.0
[q[ppatching sources
[q[pconfiguring
[q[pbuilding
Traceback (most recent call last):
  File "setup.py", line 6, in <module>
    from rdflib import __version__
  File "/tmp/nix-build-python3.3-rdflib-3.0.0.drv-0/rdflib-3.0.0/rdflib/__init__.py", line 64, in <module>
    from rdflib.term import URIRef, BNode, Literal, Variable
  File "/tmp/nix-build-python3.3-rdflib-3.0.0.drv-0/rdflib-3.0.0/rdflib/term.py", line 366
    except TypeError, te:
                    ^
SyntaxError: invalid syntax
[q[qbuilder for `/nix/store/l9qn8v5ibj30y9n503nf0zyg7kmvpanq-python3.3-rdflib-3.0.0.drv' failed with exit code 1
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2472
