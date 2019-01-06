From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zfs: not working with hardened kernel 4.20
Date: Sun, 06 Jan 2019 21:16:49 +0000
Message-ID: <53522.c451775639@nixpkgs.nixlore.dev>
In-Reply-To: <53522@nixpkgs.nixlore.dev>
References: <53522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53522#issuecomment-451775639
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In what circumstance does this occur exactly? RANDSTRUCT does mess up loading modules into a running kernel that was built against a different random seed, which I believe is what you're seeing.

See also https://github.com/NixOS/nixpkgs/commit/c68e8b05f005381ac1caf51bb28282b70242b77b#commitcomment-31850284
