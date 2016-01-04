From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [WIP] budgie-desktop: init at 10.2.2
Date: Mon, 04 Jan 2016 23:55:31 +0000
Message-ID: <12150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12150
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Budgie desktop environment from Solus. Still a few things to do, hoping to get some feedback.

Known issues:
- The task list panel applet doesn't seem to work
- SSH does not ask for password (`$SSH_ASKPASS` is set so I'm not sure why)
- Should default to Arc/Moka themes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12150
base-commit: a8217711ce0289c653506e852a065c8190781cc9
