From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Remove uses of gzip that might capture build time
Date: Tue, 20 Dec 2016 14:36:48 +0000
Message-ID: <21306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21306
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More work on extracting non-controversial stuff from https://github.com/NixOS/nixpkgs/pull/2281

No idea if this is worthwhile but for completeness ... if this is something we want I have a few more queued up (some that also fix determinism issues; none of the ones I've included in the initial batch seem make a difference ...)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21306
base-commit: b9d3898995f2a86f0b11c84d3b68bb12bb08d090
