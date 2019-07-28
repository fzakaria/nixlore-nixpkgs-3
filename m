From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo: remove darwin hack
Date: Sun, 28 Jul 2019 08:42:49 +0000
Message-ID: <65495.c515744537@nixpkgs.nixlore.dev>
In-Reply-To: <65495@nixpkgs.nixlore.dev>
References: <65495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65495#issuecomment-515744537
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, https://github.com/NixOS/nixpkgs/pull/63381 resolved most if not all remaining CF weirdness. Could you also remove CoreFoundation from buildInputs?
