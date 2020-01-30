From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/duosec: fix configuration issue with "groups" option
Date: Thu, 30 Jan 2020 19:20:25 +0000
Message-ID: <78902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78902
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
There is a bug in this module rendering the `group` option useless. The option is called `groups`. Oops!

See https://duo.com/docs/duounix for details.

###### Things done

**Absolutely nothing, I don't run this software**

ping @sdier, @reanimus, and @thoughtpolice (maybe stretching with this one...) for possible review and possible testing.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78902
base-commit: cfccb477cdb06221fac0b09212003e4828e7cc02
