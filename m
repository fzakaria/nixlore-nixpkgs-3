From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] wrapProgram for Elixir shouldn't wrap mix
Date: Thu, 09 Oct 2014 11:06:32 +0000
Message-ID: <4435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4435
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mix is an Elixir file not a bash script so executing mix falls over.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4435
base-commit: a1f6d633f6785a2c55765bde2d9a9a2e421b3c1e
