From: "saschagrunert" <saschagrunert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] conmon: 0.0.1pre52_6905a4d -> 0.2.0
Date: Wed, 29 May 2019 11:39:39 +0000
Message-ID: <62213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62213
X-GitHub-Login: saschagrunert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update conmon to v0.2.0 and move it into a dedicated package. Since we
are now using conmon as dedicated package, cri-o does not need to built
it, too.

cc @vdemeester @thoughtpolice

---
GitHub: https://github.com/NixOS/nixpkgs/pull/62213
base-commit: 24e974b904b29413a9a0ca26999102d77203e607
