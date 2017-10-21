From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] cmake: setup CMAKE_FRAMEWORK_PATH
Date: Sat, 21 Oct 2017 07:31:44 +0000
Message-ID: <30640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30640
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

This tells cmake how to find macOS frameworks. Same usage as for libraries or includes.

Fixes #26197

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30640
base-commit: 7b4db5da18b6ed3e00b0433ddb46f724b63dfa63
