From: "sh01" <sh01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS stage-2 fails cryptically when invoked with /proc but without /run
Date: Wed, 11 Jan 2017 02:58:19 +0000
Message-ID: <21224.c271764666@nixpkgs.nixlore.dev>
In-Reply-To: <21224@nixpkgs.nixlore.dev>
References: <21224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21224#issuecomment-271764666
X-GitHub-Login: sh01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That fix appears to have broken containers, and was rolled back for that reason, so this issue is present once more.
I'll look into coming up with a better fix. I expect it'll be a few days at minimum.
