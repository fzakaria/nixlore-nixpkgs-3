From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Julia: add development version
Date: Thu, 03 Sep 2015 23:07:24 +0000
Message-ID: <9649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9649
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version requires many new packages, and even after adding them I've failed at building it -- it tries to set up a Python virtualenv and install packages during a documentation build, which is a nightmare for Nix. I haven't found any shortcut around this, nor I found any way to disable documentation -- perhaps we can just patch it out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/9649
base-commit: fd5a4f0a9c66f38105d25ff6994424c967312620
