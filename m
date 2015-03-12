From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Apparmor 2.9
Date: Thu, 12 Mar 2015 10:56:05 +0000
Message-ID: <6771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6771
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice thoughts?

I'm using this myself; profile loading etc. works as before and I've not noticed any regressions.
I have some patches to update users of libapparmor, but that conflicts with master, so I might submit those later. This patch series should not affect those users at all, as the old version is still
default.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6771
base-commit: e8ff24b034226aa32eae5e6bd65b6e0555c19cf5
