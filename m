From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sequoia fails at checkPhase
Date: Mon, 07 Oct 2019 18:46:08 +0000
Message-ID: <70646.c539151124@nixpkgs.nixlore.dev>
In-Reply-To: <70646@nixpkgs.nixlore.dev>
References: <70646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70646#issuecomment-539151124
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`RUST_TEST_THREADS=1` sounds like it would make an already long checkPhase longer :rofl: 
How about we try `ulimit -n 8192`?
