From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editline: init at 1.15.3
Date: Mon, 18 Jun 2018 17:07:32 +0000
Message-ID: <41950.c398126325@nixpkgs.nixlore.dev>
In-Reply-To: <41950@nixpkgs.nixlore.dev>
References: <41950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41950#issuecomment-398126325
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah... okay I misunderstood. Avoiding libtermcap is definitely a nice feature & probably would make it easier to become a part of Nix.

@troglobit Are they roughly compatible though? For instance could we use editline for things that traditionally require libedit like OpenSSH & LLVM tools?
