From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchpatch: ignores file renames
Date: Mon, 02 Jan 2023 21:36:49 +0000
Message-ID: <32084.c1369226643@nixpkgs.nixlore.dev>
In-Reply-To: <32084@nixpkgs.nixlore.dev>
References: <32084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32084#issuecomment-1369226643
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `fetchpatch2` supposed to fix this issue? I'm trying to apply https://github.com/teeworlds/teeworlds/commit/86d6687ef07f7f05457a7f67537b650656b13820, which only renames files and nothing else and I get the error message `error: Normalized patch '/build/patch' is empty (while the fetched file was not)!`.
