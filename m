From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildInputs of python3.4 broken by commit
Date: Sun, 10 Jan 2016 16:12:10 +0000
Message-ID: <12300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12300
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a7f478a3685248ff4238991c8fededa63227d6af

needs 'buildInputs = buildInputs ++ other inputs'

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12300
