From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [18.09] mosquitto: 1.4.15 -> 1.5.3
Date: Fri, 26 Oct 2018 19:57:00 +0000
Message-ID: <49186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49186
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This is a backport of changes from master that fix several security issues that did arise in the mosquitto MQTT server.

I read through the changelog and it doesn't seem to introduce any breaking changes. There are many bugfixes. One fix on timeout behavior could be seen as breakage but AFAIK that was on an edge case and can probably be let through.

cc release managers for 18.09 @samueldr @vcunat 

###### Things done

[X] Recompiled using sandboxing on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49186
base-commit: c2ad4bfbc0dd5bbd8c2aa9bfbccdede864272acc
