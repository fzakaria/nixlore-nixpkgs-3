From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fail if patch in "patches" does not exist
Date: Fri, 19 Sep 2014 22:39:31 +0000
Message-ID: <4175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4175
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this, build will continue if the patch has not been found, as for example in http://pastebin.com/5pht4SL7.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4175
base-commit: 9d1acf8559bca503e2091e1f509de802f99e1c70
