From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Use wrapGAppsHook where possible
Date: Sat, 30 Jan 2016 14:44:15 +0000
Message-ID: <12695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12695
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR adds wrapping `GST_PLUGIN_SYSTEM_PATH` to `wrapGAppsHook` and cleans up a lot of packages to use `wrapGAppsHook` instead of creating the wrapper and specifying the environment variables manually.

This fixes missing icons in some applications. One application even failed to run previously.

Currently, this is still a work in progress because I haven't tested all applications yet.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12695
base-commit: cb858b6ee5c8c759f85dac5b454cfe528847dffc
