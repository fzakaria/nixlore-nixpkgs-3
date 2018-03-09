From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] jfbview: mark as broken (upstream issue)
Date: Fri, 09 Mar 2018 14:23:32 +0000
Message-ID: <36654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36654
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

doesn't build, incompatible with current libmupdf: https://github.com/jichu4n/JFBView/issues/17
upstream repo appears rather inactive.

cc ZHF #36453

---
GitHub: https://github.com/NixOS/nixpkgs/pull/36654
base-commit: 90b394936b374be2be7da80ef04178f262dff848
