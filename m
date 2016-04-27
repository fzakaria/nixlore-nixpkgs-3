From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mitmproxy is broken, likely everywhere, due to releases moving
Date: Wed, 27 Apr 2016 19:39:26 +0000
Message-ID: <15041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15041
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mitmproxy package expects the source tar.gz to be here: http://mitmproxy.org//download/mitmproxy-0.14.0.tar.gz

However, that is no longer available. And source seems to only be available from Pypi in Pythons "wheel" format which is apparently just a zip.

https://pypi.python.org/pypi/mitmproxy/0.17

This is probably broken on the stable releases too....

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15041
