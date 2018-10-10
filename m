From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Backport #46453
Date: Wed, 10 Oct 2018 12:51:12 +0000
Message-ID: <48155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48155
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting #46453

Not sure if this is something we actually want to backport, since there's a chance it might break some workflows for anyone who's already upgraded to 18.09. But 18.09 is still pretty new, and this *shouldn't* break any existing code. So my preference would be to backport it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/48155
base-commit: 320499ca338b1bc72c219ed6870f8e7ffa023745
