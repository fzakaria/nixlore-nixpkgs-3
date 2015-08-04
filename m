From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] debbindiff: Rename to 'diffoscope' and update 26 -> 29 (plus some Python deps)
Date: Tue, 04 Aug 2015 06:34:42 +0000
Message-ID: <9113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9113
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream has changed the project name to 'diffoscope' since "debbindiff
has grown way beyond a being just a tool to compare Debian packages."

Also ssdeep and libarchive-c need to be added as new Python deps.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9113
base-commit: f12065cba6f190289084e973b4a150c05df1bacb
