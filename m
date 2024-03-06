From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Clarissa: init at 1.0-80-g00c2581
Date: Wed, 06 Mar 2024 20:39:33 +0000
Message-ID: <69660.c1981742926@nixpkgs.nixlore.dev>
In-Reply-To: <69660@nixpkgs.nixlore.dev>
References: <69660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69660#issuecomment-1981742926
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@infinisil huh, thanks, i didn't think to look there because i didn't know by-name was now a requirement
(i don't see that in `CONTRIBUTING.md`)
(note that jumping to that anchor doesn't seem to work (because of the loading time of such a long page?))

the recommendation there does not provide enough context for me to be able to use it
(where should `inherit` be used?, what's meant with a local package set (local where?), `foo_1` refers to `../tools`, wouldn't this be `../to/tools`?)
is there an example package that already does this?
(just grepping for `inherit` yields a bit too much noise to find such)
