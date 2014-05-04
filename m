From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: http-shed fails due to network version
Date: Sun, 04 May 2014 10:48:01 +0000
Message-ID: <2496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2496
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`http-shed-0.4.0.1` has `network >=2.3 && <2.5` in its cabal file but the `network` default is version 2.5. Basically the same situation as #2495.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2496
