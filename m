From: "giogadi" <giogadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Force cmake to only search for packages in buildInputs
Date: Thu, 02 Apr 2015 21:58:51 +0000
Message-ID: <7141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7141
X-GitHub-Login: giogadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Attempt to solve issues like #6925. I can confirm that it stopped cmake from finding libraries in /usr/local in my projects.

Some background on this fix can be found [here](https://github.com/copumpkin/nixpkgs/issues/25#issuecomment-87708174).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7141
base-commit: 04e39bdb5cc52de47c741c555ec301370abfc113
