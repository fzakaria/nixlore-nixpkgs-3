From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] DSPAM spam filter and new NixOS module
Date: Sun, 10 Jan 2016 04:43:40 +0000
Message-ID: <12285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12285
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds DSPAM spam filter, along with a corresponding NixOS module. DSPAM is a spam filter, with both command-line pipe and socket (LMTP) interface. It is very configurable and (anecdotally) has the best error ratios around. It can be plugged into your favorite MTA in a multitude of ways, and resend analyzed messages for further processing via LMTP or other means.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12285
base-commit: 45ddd7f734bbffe08b751d9b923f90bc56e043ee
