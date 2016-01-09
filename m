From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Agda and Idris fail to build due to zlib version change
Date: Sat, 09 Jan 2016 00:26:14 +0000
Message-ID: <12254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12254
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti I'm not sure if you were aware of this one, but both Agda and Idris expect an older version of zlib. When I make that change locally, `Agda` builds, but `idris` still fails because one of its transitive dependencies still wants a newer version of `zlib`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12254
