From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: caffe python bindings
Date: Sat, 11 Jul 2015 16:30:01 +0000
Message-ID: <8749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8749
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the (new) caffe package, added in #8644 misses the python bindings.
```
>>> import caffe
Traceback (most recent call last):
  File "<stdin>", line 1, in <module>
ImportError: No module named caffe
```
 Because I really don't know how the python stuff works, I would be very delighted if someone else could add them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8749
