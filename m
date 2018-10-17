From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] security-tool: --prefix instead of --set w/ DYLD_INSERT_LIBRARIES
Date: Wed, 17 Oct 2018 21:49:08 +0000
Message-ID: <48316.c430801816@nixpkgs.nixlore.dev>
In-Reply-To: <48316@nixpkgs.nixlore.dev>
References: <48316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48316#issuecomment-430801816
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't think of a good reason to do this instead of linking against `sqlite` properly, making the wrapper unnecessary.
