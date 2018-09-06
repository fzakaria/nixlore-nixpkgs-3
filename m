From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] kodi: implement `kodiWithPlugins`, add more plugins
Date: Thu, 06 Sep 2018 19:48:56 +0000
Message-ID: <46196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46196
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

I tried to add YATP to Kodi, ended up rewriting a bunch of stuff.

###### Known issues

I did not touch `wrapKodi` and the default wrapped `kodi`, but, really, we should probably deprecate and then remove it.

###### Things done

- [X] It builds.
- [X] Both old `kodi` with its configuration via `nixpkgs.config` and the new `kodiWithPlugins` work.

<strike>Don't merge sooner than 2018-09-09 23:59 UTC.</strike> Merge at will.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/46196
base-commit: d261df5fc15d41a4745e1f1482fd630d207d3f79
