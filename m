From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add chessx and stockfish (chess engine)
Date: Sat, 26 Dec 2015 16:38:41 +0000
Message-ID: <11931.c167342800@nixpkgs.nixlore.dev>
In-Reply-To: <11931@nixpkgs.nixlore.dev>
References: <11931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11931#issuecomment-167342800
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin  I realised that chessx was expecting stockfish because (a long time ago), I configured it to use it as the engine, but it does normally require the user to click on the UI to set it up the first time. Thus,  I have removed mentions of it from the package.
