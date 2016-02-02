From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] closure-size: Mass replace `pkg}/bin`-style strings to refer to correct outputs
Date: Tue, 02 Feb 2016 21:16:46 +0000
Message-ID: <12779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12779
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same drill as before - scripted replace of `foo}/bin` to `foo.bar}/bin` in all cases where `${foo}/bin` doesn't exist.

cc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12779
base-commit: c9790126312119ce5a2a8ac946d9f086e7ea9f55
