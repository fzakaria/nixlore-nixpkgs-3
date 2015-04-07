From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Wine: add several dependencies
Date: Tue, 07 Apr 2015 10:32:28 +0000
Message-ID: <7234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7234
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds Wine Staging patchset as new derivation. Also, `gettext` is added for Wine translations and `mpg123` for MP3 playing without replacing Wine's `quartz.dll`. I have a feeling the latter was omitted because of licensing issues, so we can't just add it by default. cc @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7234
base-commit: 066d6146fc4d84848095b2633d4a82330c271121
