From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No output defined for shell (bash/zsh/fish) completion files
Date: Sun, 11 Dec 2016 17:17:20 +0000
Message-ID: <21053.c266294163@nixpkgs.nixlore.dev>
In-Reply-To: <21053@nixpkgs.nixlore.dev>
References: <21053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21053#issuecomment-266294163
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cool, so let's have `bin` output if it's used by derivation, `out` otherwise. I will open a new issue for documenting this.
