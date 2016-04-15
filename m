From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Restore Chromium tests
Date: Fri, 15 Apr 2016 17:14:33 +0000
Message-ID: <14732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14732
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In 3135af2511cd3dfa8e3874244c46054550c563e2, Chromium tests were removed from release deps with comment:

> This is failing because it exceeds the hydra-queue-runner size limit.

I thought, possibly wrongly, that #12794 would fix this. If it did, should we restore the tests? If it did not, what needs to be done so that we can restore the tests?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14732
