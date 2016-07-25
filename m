From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antBuild: run default hooks
Date: Mon, 25 Jul 2016 22:52:44 +0000
Message-ID: <17241.c235110833@nixpkgs.nixlore.dev>
In-Reply-To: <17241@nixpkgs.nixlore.dev>
References: <17241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17241#issuecomment-235110833
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found it! I've confused `++` with `+` for string concatenation. Now junit should fail as expected ;)
