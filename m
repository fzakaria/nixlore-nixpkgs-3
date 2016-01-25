From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fake Xcode derivation
Date: Mon, 25 Jan 2016 17:42:55 +0000
Message-ID: <12604.c174599152@nixpkgs.nixlore.dev>
In-Reply-To: <12604@nixpkgs.nixlore.dev>
References: <12604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12604#issuecomment-174599152
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin fixed

@domenkozar This derivation is 9.7KB in total and uses substituteAll pretty extensively, so my worry is that it wouldn't be as simple as it seems to break it out into its own package.
