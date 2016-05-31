From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] reattach-to-user-namespace: fix sha
Date: Tue, 31 May 2016 17:59:34 +0000
Message-ID: <15871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15871
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

The build failed because the sha was incorrect. Actually I don't quite understand how this can happen since a specific revision was specified. This PR fixes the sha.
- Built on platform(s)
  - [X] OS X

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15871
base-commit: 926c9293cb4bc0c932f7492e410441f75dc1f25d
