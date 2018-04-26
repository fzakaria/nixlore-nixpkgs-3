From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] chromium: See if Hydra obeys a 24h meta.timeout
Date: Thu, 26 Apr 2018 20:08:44 +0000
Message-ID: <39570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39570
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes #39476. Well, works around it at least.

It appears that Hydra has *some* support for setting timeout values. Experiments show that meta.timeout does carry over to timeout in builds column, but it's a bit unclear whether that actually carries through anywhere (yet?)

Discussion on #nixos-dev culminated in "let's try it!"

---
GitHub: https://github.com/NixOS/nixpkgs/pull/39570
base-commit: 5c5f5749916d8351d3bfa5db7041d841a76c219d
