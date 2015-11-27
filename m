From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] go/pup: init at 0.3.9
Date: Fri, 27 Nov 2015 02:56:11 +0000
Message-ID: <11300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11300
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(also required go/color: init at 9aae6aa)

First time I package a Go package.
- What's the `date` field for?
- Is there a better way to do what I did in `renameImports`?
- Am I meant to invoke this as `goPackages.pup.bin`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11300
base-commit: b941f3b4d281f0f348e968d11f8e9b8947fe9683
