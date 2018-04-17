From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gnupatch: fix CVE-2018-6951
Date: Tue, 17 Apr 2018 07:11:40 +0000
Message-ID: <39045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39045
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix CVE for #38993 

I can't use `fetchpatch` in `gnupatch` so I used fetchurl to fetch the patch. 
Is it an expected behavior? (I wouldn't be surprised we can't use gnupatch to build gnupatch but I didn't look at this in details).

Should I rebase this patch on `staging`?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39045
base-commit: c6a8b90d153643ff5eaaa378b8db565606059323
