From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libnsgif needs to be exposed for other packages (imv)
Date: Sat, 08 Feb 2020 04:30:56 +0000
Message-ID: <79503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79503
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The newest (next?) version of `imv` requires `libnsgif`. Right now this is only packaged inside the netsurf directory and is not available as a top level attribute for other packages (or an overlay) to use effectively.

We should split it out and then let the netsurf package consume it normally.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/79503
