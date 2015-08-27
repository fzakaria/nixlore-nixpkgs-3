From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xrdb has runtime dependency on cpp
Date: Thu, 27 Aug 2015 15:41:20 +0000
Message-ID: <9480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9480
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Obviously this is bad for closure size reduction, since we don't want the whole gcc package pulled in.

(Is xrdb even needed anymore in a modern desktop?)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9480
