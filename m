From: "thorhop" <thorhop@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Added Perl/Tk
Date: Mon, 09 Feb 2015 01:10:39 +0000
Message-ID: <6251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6251
X-GitHub-Login: thorhop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Went with the latest dev version, as it was the only one that would run with my test case (in this case it being the realTimeConfigQuickScan script that has an optional GUI mode). Running with older versions, such as 804.027 or 804.029 yielded segfaults and hash errors. In any case the latest works in my test case, but not the "stable" version. Take from that what you will.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6251
base-commit: da8ab2d9474bc01ac79743887c5041bfbc5452d1
