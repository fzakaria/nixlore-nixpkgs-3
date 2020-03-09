From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hobbes: init at latest
Date: Mon, 09 Mar 2020 11:01:37 +0000
Message-ID: <79699.c596460982@nixpkgs.nixlore.dev>
In-Reply-To: <79699@nixpkgs.nixlore.dev>
References: <79699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79699#issuecomment-596460982
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thmzlt after reading the upstream guide to building it seems like more recent `gcc` and `llvm` should work... did you try?
I believe @danieldk has a comment about `python` and `checkInputs` which hasn't been addressed yet.
