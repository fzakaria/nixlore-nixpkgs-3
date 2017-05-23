From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] NixOS tests screenshot verification system
Date: Tue, 23 May 2017 02:14:30 +0000
Message-ID: <26009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26009
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In NixOS tests, Screenshots can be taken with the `screenshot` command, but there is no way to check the correctness of a screenshot.

[OpenQA](http://open.qa/), the test system from open suse, has a very interesting [needle](http://open.qa/docs/#_needles) mechanism that allow to check if a screenshot is correct by comparing sections of it with a reference.
Having a similar mechanism available in NixOS tests would greatly improve how graphic software and features are tested.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26009
