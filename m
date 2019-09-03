From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] firefox: 68.0.2 -> 69.0
Date: Tue, 03 Sep 2019 21:26:52 +0000
Message-ID: <67924.c527647335@nixpkgs.nixlore.dev>
In-Reply-To: <67924@nixpkgs.nixlore.dev>
References: <67924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67924#issuecomment-527647335
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:thinking: Borg claims about 23k rebuilds for this PR, and there's 55k remaining for staging-next on Hydra (including the NSS bump).  The other CVEs fixed in current master..staging-next seem less important at a quick look, though.  It's not clear to me which way to go.
