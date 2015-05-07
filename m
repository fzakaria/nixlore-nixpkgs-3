From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add EventStore package
Date: Thu, 07 May 2015 19:10:18 +0000
Message-ID: <7752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7752
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also paramerises the V8 expression so that we can build with the required version.

---

https://geteventstore.com/

Would love to get feedback to see if this is an appropriate approach. I didn't want to duplicate the V8 expression since it compiles fine just with a different version and src.

Should we have a top-level `v8_3_24_10` attribute?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7752
base-commit: 8f74b653d22e22b47d8e5e5724397ec9d12bda22
