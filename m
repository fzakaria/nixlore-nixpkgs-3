From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] [WIP] release-cross: Try cross compiling from darwin too
Date: Tue, 07 Feb 2017 17:30:49 +0000
Message-ID: <22526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22526
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Most of the from-darwin builds will probably fail, but I'd like to know how. I'm going through my past cross PRs looking for regressions. This PR will fix them each time, for an "alternative" fixed history 

###### Things done

Looking at hashes so when its ready already-building packages should stay the same.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/22526
base-commit: 3aff6c07ab2909ba5006d3258d99cb105a45a17b
