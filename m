From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] youtube-dl: wrap with ffmpeg
Date: Wed, 25 Mar 2015 22:27:09 +0000
Message-ID: <6985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6985
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

youtube-dl uses ffmpeg for post-processing and fixups. The ffmpeg used
can be overridden or libav can be substituted.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6985
base-commit: eff3fa79496c98715af34284f6e2bfd4ac84771b
