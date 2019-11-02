From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages: Switch to lib.makeScope for `overrideScope` support
Date: Sat, 02 Nov 2019 14:22:29 +0000
Message-ID: <67422.c549048236@nixpkgs.nixlore.dev>
In-Reply-To: <67422@nixpkgs.nixlore.dev>
References: <67422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67422#issuecomment-549048236
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neat and hacky!

Yeah I think the only thing missing here is docs wanted by @FRidh, but I'm frightened by xml. Imo leaving out docs for this isn't too bad, because nobody would even know they could now use `.overrideScope'` without looking at the source code, so no need to point out to people to not use it for `python-packages.nix` either. We can add docs later still.
