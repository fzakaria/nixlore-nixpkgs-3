From: "apeyroux" <apeyroux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add The Little Brother's Database (lbdb) package
Date: Tue, 27 Aug 2013 07:36:21 +0000
Message-ID: <869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/869
X-GitHub-Login: apeyroux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added lbdb. Utility to manage contacts in mutt. 

I use _finger_bsd_ to compile because if i dont use it, I get an error in execution:

`lbdbq: line 74: m_finger_query: command not found`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/869
base-commit: 3a2506c4b410fa738299b77caa5a0d7c73507ff6
