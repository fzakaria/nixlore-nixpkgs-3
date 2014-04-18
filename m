From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] fix missing su in steam chrootenv
Date: Fri, 18 Apr 2014 11:04:49 +0000
Message-ID: <2307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2307
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need su because steam can't run as root.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2307
base-commit: 14cdaec895c5ab9cc11c5467731644cf8c629aae
