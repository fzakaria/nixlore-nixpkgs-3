From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: limit size of systemd journal to 256M by default
Date: Tue, 06 May 2014 10:22:21 +0000
Message-ID: <2539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2539
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The systemd default is 10% of FS, which is IMHO way too much.
Perhaps that was the reason why a simple look at tail of the logs
took reading hundreds of megabytes (for the single last log message to appear).

I only have negligible server experience -- any comments?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2539
base-commit: 81a05aabbe630a316d89ed717d9880ddd5e777a5
