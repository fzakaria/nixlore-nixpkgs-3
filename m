From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] google-fonts: Fix typos in homepage, description
Date: Sat, 29 Oct 2016 20:08:39 +0000
Message-ID: <19976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19976
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the `meta`data for the `google-fonts` package --
- the `homepage` field was set to the URL
  https://www.google.com/fontsl, which would appear to be a
  misspelt version of https://www.google.com/fonts, which now
  redirects to https://fonts.google.com.
- the `description` field referred to Google Fonts as "Google Font".

This patch corrects these errors, and updates the `homepage` URL.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/19976
base-commit: 750af04badf015dfd1d9b2ec181e959b49927a42
