From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tests: Leftover tasks towards unified Python integration tests
Date: Mon, 30 Mar 2020 18:15:20 +0000
Message-ID: <72828.c606158984@nixpkgs.nixlore.dev>
In-Reply-To: <72828@nixpkgs.nixlore.dev>
References: <72828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72828#issuecomment-606158984
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tfc I thought of the same thing as @flokli as what to do with the broken tests. A test being broken and that can't be translated to the python driver isn't very useful. There's not many, and they will continue to exist in the git history, so we can just remove them if we have to. A final issue can be opened so people can be aware of this.
