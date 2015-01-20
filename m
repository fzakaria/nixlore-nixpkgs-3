From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Perl: remove unused URIURL (duplicate of URI)
Date: Tue, 20 Jan 2015 05:43:54 +0000
Message-ID: <5861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5861
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushing mainly out of curiosity as to what I'm missing...

The only dependent package, `URIFind`, seems to work fine without it. So does `URIFind`'s only dependent package, `CatalystActionREST`.

(@shlevy? :-)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5861
base-commit: f8710f9d81d198ea39538c6a492893005f54051f
