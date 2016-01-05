From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] torbrowser: add missing shebang to wrapper script
Date: Tue, 05 Jan 2016 17:03:34 +0000
Message-ID: <12162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12162
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wondered why I would get `Exec format error` trying to launch torbrowser from fish..turns out the wrapper was never a valid script.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12162
base-commit: 1974ced66625c983b251b3cc6de62b4b46cef551
