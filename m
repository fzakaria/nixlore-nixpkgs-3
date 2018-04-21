From: "joehealy" <joehealy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python amqplib outdated
Date: Sat, 21 Apr 2018 11:52:06 +0000
Message-ID: <39299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39299
X-GitHub-Login: joehealy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

current package of amqplib is for version 0.6.1. This version does not support SSL connections. Version 1.0.2 supports SSL connections and was released in 2011.

The upgrade is trivial and available at:

https://github.com/joehealy/nixpkgs/commit/d891a0353c89a665447a9a00e453b83f90d5427c

I'm not sure how to do this as a pull request.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39299
