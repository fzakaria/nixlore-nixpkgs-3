From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [Backport release-26.11] angie: 1.12.5 -> 1.12.8
Date: Sat, 02 Jan 2027 16:54:46 +0000
Message-ID: <610677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610677
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Manual backport to `release-26.11` of #603468. The bot could not cherry-pick it because this branch still carries angie 1.12.5, so the `version` line the master commit changes does not exist here; the same two lines (version and source hash) are applied against 1.12.5.

Carries the 1.12.7 security fixes and the 1.12.8 bugfixes.

**Before merging, ensure that this backport is [acceptable for the release](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#changes-acceptable-for-releases).**

Even as a non-committer, if you find that it is not acceptable, leave a comment.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/610677
base-commit: 8ae23f8b56386510fd570c7cccbe7d6b35952728
