From: "boronine" <boronine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Change download URL for IDEA editor
Date: Sat, 07 Feb 2015 01:34:33 +0000
Message-ID: <6211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6211
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old download links were giving me sha mismatches during build. Worse than that, the link seemed to return non-identical files when fetched multiple times. I grabbed the new link from IntelliJ download page. Unlike the old one, this one comes with a corresponding sha file, which is nice:

https://download.jetbrains.com/idea/ideaIC-14.0.3.tar.gz
https://download.jetbrains.com/idea/ideaIC-14.0.3.tar.gz.sha256

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6211
base-commit: 6e6b728ace9b80a38c3be687dfd359f692c591bb
