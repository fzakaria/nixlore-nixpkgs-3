From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FOSS music trackers packaging effort
Date: Fri, 31 Jul 2020 20:34:45 +0000
Message-ID: <81815.c667345267@nixpkgs.nixlore.dev>
In-Reply-To: <81815@nixpkgs.nixlore.dev>
References: <81815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81815#issuecomment-667345267
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - [ ] `bambootracker`

Merged! Can finally be ticked off the list. :smile: 

---

- [ ] `snestracker` { - [H](https://github.com/bazzinotti/snestracker) -}

Quite new, and I'm talking to the dev about what can be done to improve packaging. It does some *awful* things:

- Compiling, including and unconditionally expecting `unrar` at runtime
- In-tree tools with unclear/conflicting licensing
- Some path detecting problems making it necessary for the binaries to reside in `$out/share/snestracker/`

Once these problems are solved, I plan to open a PR.
