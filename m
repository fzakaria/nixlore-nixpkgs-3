From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nodejs: Fix build on Darwin
Date: Tue, 29 Sep 2015 01:07:33 +0000
Message-ID: <10126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10126
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should fix #10109 and replace #10095

@utdemir Could you test that this works for you?

I hope, the stdenvDarwin condition for libtool is correct.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10126
base-commit: c6de42d4d4b4eb99dd785735647761696ff6eac0
