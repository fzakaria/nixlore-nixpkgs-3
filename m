From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ncmpcpp: add support for optional screens
Date: Sun, 08 Feb 2015 09:32:14 +0000
Message-ID: <6226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6226
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only change to the defaults is that fftw is not passed as a build input by default, it is only needed if the visualizer screen is enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6226
base-commit: ac99fefae1e9300a24bbe76ba2cf6f5d390b6a20
