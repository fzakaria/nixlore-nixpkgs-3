From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix darwin build
Date: Mon, 08 Aug 2016 05:47:29 +0000
Message-ID: <17584.c238146895@nixpkgs.nixlore.dev>
In-Reply-To: <17584@nixpkgs.nixlore.dev>
References: <17584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17584#issuecomment-238146895
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look like there's still something missing. `cargo search` segfaults, not sure why. https://gist.github.com/LnL7/6dcae9410d18d20e3ef8b0a7b4afda10
