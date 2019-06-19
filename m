From: "jabranham" <jabranham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CVE-2019-11707: Firefox Type confusion in Array.pop
Date: Wed, 19 Jun 2019 12:52:12 +0000
Message-ID: <63519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63519
X-GitHub-Login: jabranham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Firefox needs updating to 67.0.3 to fix this flaw:

> A type confusion vulnerability can occur when manipulating JavaScript objects due to issues in Array.pop. This can allow for an exploitable crash. We are aware of targeted attacks in the wild abusing this flaw.

https://www.mozilla.org/en-US/security/advisories/mfsa2019-18/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63519
