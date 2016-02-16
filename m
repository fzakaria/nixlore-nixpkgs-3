From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium/plugins: Fix widevine substitution
Date: Tue, 16 Feb 2016 02:01:49 +0000
Message-ID: <13020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13020
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: #12840
Related to: 61042a5b6ac89166180b9257fa72c478439d3753

61042a5 changes the replaced token from `$something` to `@something@`. This commit repeats that change in one additional location used by the WideVine plugin

cc: @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13020
base-commit: 932d2cbd2c955d80856b2750bfb4059cfe4bee74
