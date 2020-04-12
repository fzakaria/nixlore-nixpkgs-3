From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix: Socket path too long on macOS (regression)
Date: Sun, 12 Apr 2020 21:41:51 +0000
Message-ID: <84803.c612680014@nixpkgs.nixlore.dev>
In-Reply-To: <84803@nixpkgs.nixlore.dev>
References: <84803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84803#issuecomment-612680014
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kalbasit You need to build _using_ a version of nix with that patch, which means you'll need to use the TMPDIR workaround to bootstrap this until it's backported and released.
