From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] python pandas: disable specific test for darwin
Date: Wed, 28 Oct 2015 13:00:49 +0000
Message-ID: <10669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10669
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable specific test that failed on darwin. See also #9207 
@datakurre @sanbor @domenkozar 

By the way, pandas did build without problems for Python 3.4 on x86-64. I can't explain why Hydra wasn't able to build it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10669
base-commit: efd652965bbdbeca619210236eabe3b004c3f315
