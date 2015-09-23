From: "jerith666" <jerith666@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] postfix service: fix recipientDelimiter not to be dependent on sslCert
Date: Wed, 23 Sep 2015 01:09:38 +0000
Message-ID: <10009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10009
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no reason I know of that these options should be tied together.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10009
base-commit: df665ded7e9a5980c6ae51a9df8203706c1150c9
