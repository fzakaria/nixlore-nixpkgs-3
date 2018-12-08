From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostscript: 9.25 -> 9.26
Date: Sat, 08 Dec 2018 21:37:40 +0000
Message-ID: <51746.c445491836@nixpkgs.nixlore.dev>
In-Reply-To: <51746@nixpkgs.nixlore.dev>
References: <51746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51746#issuecomment-445491836
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This causes mass rebuild so should probably lend to `staging` branch first. On the other hand, it's a critical security issue, so I am not sure.

@grahamc @fpletz @domenkozar what's our policy for security-related patches that cause mass rebuilds?
