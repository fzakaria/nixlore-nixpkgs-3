From: "svenkeidel" <svenkeidel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gpodder: update from 3.8.0 to 3.8.3
Date: Mon, 17 Nov 2014 20:13:42 +0000
Message-ID: <5020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5020
X-GitHub-Login: svenkeidel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

I updated the gpodder package. I also moved the entries from `propagatedBuildInputs` to `pythonPath`, which is more appropriate for this package. The `gpodderHome` and `gpodderDownload` variables are removed, because they are useless. The variables should be set as normal environment variables.

Best,
Sven

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5020
base-commit: 2d3ec7d6f8c66c92c3f3e06c2c8e6fe8492f284a
