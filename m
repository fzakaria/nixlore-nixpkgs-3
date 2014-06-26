From: "MoritzMaxeiner" <MoritzMaxeiner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix network-manager-applet startup issue
Date: Thu, 26 Jun 2014 17:45:09 +0000
Message-ID: <3099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3099
X-GitHub-Login: MoritzMaxeiner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When starting nm-applet, I was always getting

'GLib-GIO-Message: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.'

To solve this I applied the same changed that were done for virt-manager in [https://github.com/NixOS/nixpkgs/commit/413ebfb2469b394a4f4d48ba3567be3c68344722]

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3099
base-commit: 1c5a92c53048f04553979341dbe128a719924144
