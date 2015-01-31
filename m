From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Add vdirsyncer (+ request_toolbelt, atomicwrites python packages)
Date: Sat, 31 Jan 2015 11:32:35 +0000
Message-ID: <6076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6076
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

this PR adds the following python libraries:
- requests_toolbelt
- atomicwrites

To be able to add
- vdirsyncer

A syncing application for the vdir storage format which can be used to sync ownCloud calendar and contacs (vcf, ical files).

~~It is WIP, though it builds on my machine. I'd like to clean up the history before merging!~~

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6076
base-commit: 73c43b4e4f9d47e4a47fef6b210fb97a1ad8cc75
