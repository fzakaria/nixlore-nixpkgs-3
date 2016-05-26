From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmux: fix TMUX_TMPDIR on OSX
Date: Thu, 26 May 2016 11:54:25 +0000
Message-ID: <15693.c221850659@nixpkgs.nixlore.dev>
In-Reply-To: <15693@nixpkgs.nixlore.dev>
References: <15693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15693#issuecomment-221850659
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I should have caught this initially and saved us all some grief, so that's my bad ... but I think the best solution is to remove the wrapper outright and rely on `tmux`'s default.
