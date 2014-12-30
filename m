From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix user-facing typos (mainly in descriptions)
Date: Tue, 30 Dec 2014 02:20:19 +0000
Message-ID: <5504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5504
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no fan of wanton clean-ups and don't mind the occasional mistake, but one should probably avoid things like "ouput" and "developement" in package descriptions just for the sake of searchability.

Hence a light New Year's clean-up patch. Bring user-visible strings closer to the same high quality as the code. Increase user confidence. Professionalism. Become more attractive. Exercise.

I didn't mess with the often awkward grammar, or spelling errors in comments, code*, and other "user-invisible" text. Nor did I touch any auto-generated files that were clearly marked as such.

[\* Apart from "mlmmj-recieve", which is just wrong.]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5504
base-commit: e62e634128275509d3818d4cbf11bfa64e9f51af
