From: "shunxing" <shunxing@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Upgrade pandas, remove unnecessary tests.
Date: Fri, 19 Jun 2015 15:31:36 +0000
Message-ID: <8411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8411
X-GitHub-Login: shunxing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi guys, this is my first pull request so I hope I didn't mess up anything...

Anyway, I wanted to install a newer stable of version of pandas (0.16.1 instead of 0.15.0) and I managed to do it locally.

I have noticed that there was a pre-check script modifying the pandas test files so I fixed them according to version 0.16.1. After that, all tests passed with success on my machine.

Specifically, I upgraded the name variable to match 0.16.1 and changed the sha256 to its new value. As mentionned, I removed the preCheck variable that contained the two tests that seem to be passing (at least on my machine) with this new version.

Thank you guys,
shunxing

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8411
base-commit: 8c29f2f948b61156ee8290b9480270755382f596
