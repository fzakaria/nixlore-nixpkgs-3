From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: implement option to disable automatic kernel module loading
Date: Thu, 06 Apr 2017 14:26:09 +0000
Message-ID: <24681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24681
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
The rationale for this over simply setting the sysctl knob is to allow some legitmate kernel module loading to occur; the naive solution breaks too much to be useful.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/24681
base-commit: 7ee05dff30a16ba12d869693d3f7fa93291d12e1
