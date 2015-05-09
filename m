From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/8] [WIP] Add services file for taskwarrior server service
Date: Sat, 09 May 2015 06:16:42 +0000
Message-ID: <7771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7771
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adressing #7729 

This is my approach on a service definition for taskserver. Unfortunately, I'm a bit stuck here, **maybe someone can help me?**

[Documentation for taskserver](http://taskwarrior.org/docs/taskserver/setup.html) and how to install.

---

as @bjornfor suggested, a list of things which need to be covered:
- [x] Certificate generation (once)
- [ ] Key generation (once)
- [ ] User creation (on the taskserver) (declarative)
- [ ] Export information the user needs in his `taskrc` file
  - [ ] Key
  - [ ] User-Certificate
  - [ ] CA-CertificateJJ
  - [ ] Credentials

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7771
base-commit: 901adb14e8b058c0cddd6a779952842a55186c54
