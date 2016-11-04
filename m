From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Create a "high security" profile
Date: Fri, 04 Nov 2016 16:48:22 +0000
Message-ID: <20161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20161
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an easy way to reduce the barrier to creating a secure NixOS system.

It could include such things as:

- haveged
- containers
- fail2ban
- clamav
- grsec
- dnscrypt
- tcpcryptd

also, optionally networking layers in separate contains such as:
- tor 
- cjdns
- i2p

and then use iptables to route all traffic through those containers.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20161
