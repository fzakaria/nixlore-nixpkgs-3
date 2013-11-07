From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Systemd/journalctl: support for multiline messages
Date: Thu, 07 Nov 2013 02:41:11 +0000
Message-ID: <1180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1180
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Multiline messages still does not get properly displayed and this breaks stack traces and similar multiline messages and makes them unreadable.

Looks like we need this commit: https://github.com/systemd/systemd/commit/31f7bf1994523f5b8fd014c69b97e09d7043d9ff

I would really appreciate if this gets included.

Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1180
