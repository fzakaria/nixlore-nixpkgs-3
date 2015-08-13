From: "Epitrochoid" <Epitrochoid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Splitting Calligra Suite into multiple packages
Date: Thu, 13 Aug 2015 19:27:12 +0000
Message-ID: <9238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9238
X-GitHub-Login: Epitrochoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently the Calligra suite is a single package containing all ten programs that make it up. For many users (including me) it would be more convenient and save disk space to have individual packages for each program in the suite.

Are there other users who would prefer individual packages for each program? If so what would be the best way to implement this? A multiple outputs package was suggested on IRC which would have the benefit of not massively increasing build times for users of the entire suite.

cc (current maintainers) @urkud  @Phreedom

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9238
