From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs: remove souper-2017-03-23
Date: Wed, 15 May 2019 00:22:45 +0000
Message-ID: <61509.c492457728@nixpkgs.nixlore.dev>
In-Reply-To: <61509@nixpkgs.nixlore.dev>
References: <61509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61509#issuecomment-492457728
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something like that would be nice but we'd probably want something a little more automatic maybe? It would be awesome if this could just occur in some automatic way, though there's a lot of edge cases to think about (what if a previously used, ancient top-level attrname is reused?) Might be worth opening an issue about.

(Also, I hope I didn't sound snippy in this issue, I truly do think it's fine to have valid reasons to keep old packages, or even simply *not want* to remove them -- but I believe removing unneeded, costly things is ultimately in the best interests of everyone. After all, if we're all contributors, we have to clean our own house *sometimes*.)
