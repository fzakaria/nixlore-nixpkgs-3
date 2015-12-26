From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add chessx and stockfish (chess engine)
Date: Sat, 26 Dec 2015 17:22:51 +0000
Message-ID: <11931.c167347109@nixpkgs.nixlore.dev>
In-Reply-To: <11931@nixpkgs.nixlore.dev>
References: <11931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11931#issuecomment-167347109
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@luispedro If chessx really benefits from stockfish, we should somehow make it discover it automatically (maybe via a small patch to the source if it doesn't support an environment variable).
