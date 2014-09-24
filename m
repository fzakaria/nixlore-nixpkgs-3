From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: apply patch for CVE-2014-6271
Date: Wed, 24 Sep 2014 21:21:35 +0000
Message-ID: <4263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4263
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix for CVE-2014-6271 (938976.patch)
issue: https://bugzilla.redhat.com/show_bug.cgi?id=1141597

this patch works as it is "advertised" on this site
https://securityblog.redhat.com/2014/09/24/bash-specially-crafted-environment-variables-code-injection-attack/

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4263
base-commit: 9ce2cca6aa4523a0776a565597cc69be42f9781d
