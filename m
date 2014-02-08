From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fixed download of andagii.zip
Date: Sat, 08 Feb 2014 10:14:02 +0000
Message-ID: <1706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1706
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Download of andagii.zip failed with 403 because curls user-agent is
filtered out. Fixed by providing a different user-agent.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1706
base-commit: 989bfbac7907eb01b6fb6e6183bcfc9c3198bddc
