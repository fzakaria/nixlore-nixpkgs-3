From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build of NixPkgs manual is broken
Date: Sun, 10 Feb 2019 20:22:08 +0000
Message-ID: <55014.c462168374@nixpkgs.nixlore.dev>
In-Reply-To: <55014@nixpkgs.nixlore.dev>
References: <55014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55014#issuecomment-462168374
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Anton-Latukha if you are still having issues on master (or a revision where #55040 is merged) make sure you `make clean` before using `make`, and otherwise, re-open with more details.
