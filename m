From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build all derivations on Linux, unless specified otherwise
Date: Sat, 05 Nov 2016 11:26:40 +0000
Message-ID: <19990.c258605764@nixpkgs.nixlore.dev>
In-Reply-To: <19990@nixpkgs.nixlore.dev>
References: <19990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19990#issuecomment-258605764
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat yeah `[ "x86_64-linux" ]` seems more reasonable. I'll setup a jobset once Hydra is bored.
