From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pass: fixes .wrapped-pass in usage
Date: Fri, 29 Jan 2016 17:52:51 +0000
Message-ID: <12675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12675
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When using `pass --help` for example the PROGRAM name is ".wrapped-pass"
instead of "pass".

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12675
base-commit: f272c1cbb66af242b80d17ffef3282fd15cc12ac
