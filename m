From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename Python package dns to dnspython
Date: Thu, 07 Dec 2017 08:12:11 +0000
Message-ID: <32404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32404
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`dnspython` Python package is named `dns` in nixpkgs. Should be renamed to `dnspython` because that is the name of the package in PyPI. Keep the old name available for backwards compatibility until 18.09. Raise deprecation warning if using `dns` instead of `dnspython`.

I would have done this but I couldn't find information on how to do this kind of deprecation.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32404
