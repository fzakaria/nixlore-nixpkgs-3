From: "urv" <urv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pcsclite: $out was misspelled
Date: Sat, 22 Mar 2014 12:38:53 +0000
Message-ID: <2000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2000
X-GitHub-Login: urv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

$(out) was evaluated to an empty string and hence pcscd didn't startup:

  configfile.l:234:tok_error() tok_error: invalid value line ...

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2000
base-commit: 451bc020e1b7027ba65399f560e26e72ade73647
