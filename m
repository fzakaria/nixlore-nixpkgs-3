From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] shake: fix binary dependency at binary_0_7_2_1
Date: Wed, 04 Jun 2014 19:55:33 +0000
Message-ID: <2828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2828
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I needed this to build hoogle-local with GHC 7.4.2 and 7.6.3, although I never needed it before this week.  Do you know of anything that changed recently to require this?  Is it a correct change?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2828
base-commit: 853f2ca9d589f5bec52df1adb70b642ff45f9a45
