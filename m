From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Policy for outdated packages
Date: Fri, 20 Apr 2018 20:27:58 +0000
Message-ID: <39282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39282
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently, it seems that outdated packages with known security issues are the default choice for some people. 

Mono, as an example:

The repo is full of versions and exactly the oldest from 2015 is the default.

Packages like FSharp build on it.

Someone in the IRC said it is the common policy, that the attribute without any version number added to its name is that one "which we are the least scared to use"

I really hope that you are scared by an unmaintained software from 2015.
Otherwise, I am.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39282
