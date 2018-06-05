From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking of projects that are migrating from GitHub (to GitLab, etc.)
Date: Tue, 05 Jun 2018 09:25:02 +0000
Message-ID: <41477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41477
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![screenshot_20180606_194325](https://user-images.githubusercontent.com/20933385/41052698-2f04afc0-69c2-11e8-810d-65bfa3c30657.png)

[GitLab monitoring is here](https://monitor.gitlab.net/dashboard/db/github-importer?orgId=1)

This is a meta issue thread about projects migrating their upstream from GitHub to GitLab and other places.

How we can structure tracking of this changes?

It is better if someone with Maintainer authority can close this issue and reopen a thread like this, or maintainers form a unified strategy how we handle this and inform the community.

---

Folowing @volth in https://github.com/NixOS/nixpkgs/issues/41448#issuecomment-394522865:

volth:
```
16000 of fetchFromGitHub across nixpkgs

We will definitively get a lot of dead links, if not as the result of Microsoft activity then as the result of developers deleting their accounts

```
---

For example, if GitHub URL becomes unresponsive, something accordingly watch does the same project exists on GitLab. Maybe after call `fetchFromGitHub` fails - launch does it on according `fetchFromGitLab` (gitlab.com) URL, and output a message "Please look, maybe project migrated to GitLab <url>" that can cover huge part of cases of migration.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41477
