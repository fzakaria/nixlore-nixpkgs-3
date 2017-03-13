From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?=C2=ABNightly_52.0=C2=BB_as_provided_by_the_`firefox`_package_c?= =?utf-8?q?rashes_on_master?=
Date: Mon, 13 Mar 2017 19:02:12 +0000
Message-ID: <23857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/23857
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After a recent update there are crashes in many situations.

### Steps to reproduce

Install NixOS, enable X11, use `xterm` session, launch a WM (I used IceWM) manually.

Launch Nightly by typing `firefox`.

Press `Ctrl-k` (search), `Alt-Down` (choose search provider), `Up` (highlight «Change Search Preferences»), `Enter` (select the search preferences entry).

Expected: search preferences tab appears.

Observed: segmentation fault.

## Technical details

Checked on a clean NixOS VM at version 17.09.c8c4902 c8c4902ee14fd4c627e12439102bd506a447921c

---
GitHub: https://github.com/NixOS/nixpkgs/issues/23857
