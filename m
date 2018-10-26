From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] [18.03] mosquitto: 1.4.14 ->1.5.3
Date: Fri, 26 Oct 2018 19:57:02 +0000
Message-ID: <49187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49187
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a backport of a bunch of changes from master that fix several security issues that did arise in the mosquitto MQTT server.

I read through the changelog and it doesn't seem to introduce any breaking changes. There are many bugfixes. One fix on timeout behavior could be seen as breakage but AFAIK that was on an edge case and can probably be let through.

cc release managers for 18.03 @fpletz @vcunat 

###### Things done

[X] Recompiled using sandboxing on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49187
base-commit: b4e3a404e67d7c12c7e36ad5b98f88f8e0c58709
