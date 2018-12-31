From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add nixos cpufreq max min options
Date: Mon, 31 Dec 2018 14:47:31 +0000
Message-ID: <53041.c450653802@nixpkgs.nixlore.dev>
In-Reply-To: <53041@nixpkgs.nixlore.dev>
References: <53041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53041#issuecomment-450653802
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh actually, I haven't thought of this but this change will actually issue a warning for most NixOS users, and there's been some push against that, see https://github.com/NixOS/nixpkgs/pull/44107

So I think maybe an alias option is better.
