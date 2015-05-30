From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Interactive `env` for developing Agda packages, and misc cleanup
Date: Sat, 30 May 2015 19:51:53 +0000
Message-ID: <8077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8077
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The first commit is what @Fuuzetsu wanted in the comments for https://github.com/NixOS/nixpkgs/pull/7769.
- The second commit makes the unreadable diff but has no effect on the evaluated expression.
- The third commit does just what it says it does.
- The forth commit is the only part that needs real testing. hence the [WIP]. Since I believe no package used added `null`s that `preprocess` would removed, travis should hopefully move quickly.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8077
base-commit: 4c898aad5115b8e2967003b9b78cb9f4ff8f3843
