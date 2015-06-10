From: "KaiSforza" <KaiSforza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libevent Remove python dependency
Date: Wed, 10 Jun 2015 00:11:01 +0000
Message-ID: <8257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8257
X-GitHub-Login: KaiSforza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it optional with libevent-rpcgen, and because rpcgen.py only works
with python2, do a check to see if it's using python2 to be safe.

It's only needed for the event_rpcgen.py script, which I haven't seen used anywhere.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8257
base-commit: 9395a4c645530d17e21b76f46384954d2417a668
