From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] zoom-us: fix web login
Date: Thu, 19 Dec 2019 19:17:36 +0000
Message-ID: <76056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76056
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/75903
Partially helps with https://github.com/NixOS/nixpkgs/issues/73532, because it is now possible to disable `embeddedBrowserForSSOLogin` and login via browser

cc @dtzWill @tadfisher @mkg20001 @pbogdan 

cc @worldofpeace @bjornfor @ttuegel maybe it is possible to reuse existing wrapper, I haven't found a way.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/76056
base-commit: 2fd95ac349eb445871126dbe601b5362552fa696
