From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Get rid of python2.7 optional attrs
Date: Sun, 08 Mar 2015 17:59:24 +0000
Message-ID: <6718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6718
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python infrastructure now provides a way to specify what interpreters a package supports, so `// optionalAttrs isPy27` can be ommited.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6718
