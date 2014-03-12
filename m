From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] conky: add config options
Date: Wed, 12 Mar 2014 16:57:53 +0000
Message-ID: <1931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1931
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds config options to conky.

I have only activated features without any extra dependencies by default. This means that users of the old package may have to set these variables accordingly to not break their current configuration. But I guess that using such a minimal default configuration is the right thing to do on long term especially in comparison to the old package which seemed to reflect someones personal preferences.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1931
base-commit: c0c835dccee7d05df14d424eb7a4fbb9bd3684da
