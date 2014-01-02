From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Set chunksync package's NIX_LDFLAGS to "-lgcc_s"
Date: Thu, 02 Jan 2014 16:41:42 +0000
Message-ID: <1450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1450
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works around the `pthread_cancel` issue.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1450
base-commit: 7fd542fad9def2c4b6a20c226e29c868e1eae672
