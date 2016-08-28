From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qt5: Use absolute paths in Cmake (re-commit after revert)
Date: Sun, 28 Aug 2016 10:35:40 +0000
Message-ID: <18056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18056
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

We decided to revert 7a9e04943dc82294037ec03e6eadf23d2933f821 (via 17f9b21c09aeed162ac8da5be6edab3a311d5556) as it caused the build of `qtbase` to fail. To me it looks like some regexp gone wrong on the patches causing them to not apply anymore.

I'm sorry for causing extra work here, and I'd be happy to write a fix. Unfortunately I don't know too much about cmake and failed to fix the patch. 

CC @ttuegel, @obadz

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18056
