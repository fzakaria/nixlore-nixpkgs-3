From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] kdevelop: 4.7.1 -> 4.7.3
Date: Fri, 11 Mar 2016 21:07:29 +0000
Message-ID: <13843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13843
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested on channels/nixos-15.09 but not this PR as-is (I have cherry-picked it to master).

The new patches fix some cmake error having something to do with a target name conflict related to gettext.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13843
base-commit: ab2b2670c8b9addd675d77941db60ae45f9c672f
