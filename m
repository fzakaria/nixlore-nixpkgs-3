From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: don't break if `builtins.trace` is used in `<nixos-config>`
Date: Mon, 09 Sep 2019 12:08:54 +0000
Message-ID: <68121.c529441997@nixpkgs.nixlore.dev>
In-Reply-To: <68121@nixpkgs.nixlore.dev>
References: <68121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68121#issuecomment-529441997
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well I'm not a fan of this change because it just makes code uglier. I still think by separating stdout and stderr from the start this could be made a lot cleaner.
