From: "8573" <8573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `drive` can't pull files, needs update
Date: Fri, 21 Oct 2016 10:00:03 +0000
Message-ID: <19749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19749
X-GitHub-Login: 8573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of the `drive` package in nixpkgs is affected by [an
issue](https://github.com/odeke-em/drive/pull/735) that prevents it from pulling (downloading)
files from Google Drive; this issue should be fixed if the package is
updated to version 0.3.8 or newer (the current version being 0.3.8.1).

(I would update it myself, but I lack sufficient familiarity with Go
and `go2nix`.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19749
