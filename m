From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xen fails to build on master
Date: Tue, 01 Mar 2016 10:36:48 +0000
Message-ID: <13590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13590
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried updating it, but no luck. I think the new glibc 2.23 is the reason for configure fail: http://hydra.nixos.org/build/32552024/log/tail-reload

I've only been able to find arch having the same issue, no patch yet.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13590
