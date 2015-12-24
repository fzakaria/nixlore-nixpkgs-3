From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Add chessx and stockfish (chess engine)
Date: Thu, 24 Dec 2015 13:35:11 +0000
Message-ID: <11931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11931
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are utilities to analyse chess games (a viewer, chessx; and a chess engine, stockfish).

The chess engine is actually optional for chessx usage, but I it's a very useful add-on and the whole stockfish package takes on 344K on disk, so I chose to just list it as a `propagatedBuildInput` so users get it automatically.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11931
base-commit: d27dd125716bbaeb42109a08821a2fe420579c7f
