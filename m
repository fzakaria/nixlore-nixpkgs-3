From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Clojure doesn't list all dependencies on classpath
Date: Sun, 18 Feb 2018 19:01:16 +0000
Message-ID: <35136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35136
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://travis-ci.org/hackberryhike/hackberryhike.com/builds/343076733
https://travis-ci.org/hackberryhike/hackberryhike.com/builds/343080956 (after adding `org.clojure/data.json` to `deps.edn`)

This has happened after 77fead018146843ae8dce908af0c6d9404c8c87e and 8ac63bd82c1e1a4c22f363d8ffb6546bb5ae18f5. Probably the version bump.

Can I revert this? /cc @bendlas

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35136
