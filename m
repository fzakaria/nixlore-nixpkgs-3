From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add kippo SSH honeypot service.
Date: Wed, 25 Dec 2013 07:37:52 +0000
Message-ID: <1407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1407
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was quite a bit a NixOS specific things that had to be moved around. I tried to stay within the FHS guidlines.  Let me know if there's a standard way to do something that I missed. (or if there's a way to use buildPythonPackages)

This is fairly easy to run with just an enable=true; hostname="whatever.com"; and an iptables port redirect.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1407
base-commit: 3c1e0ec7b9f5ffa68adf31c41be69a7a81e8f5b4
