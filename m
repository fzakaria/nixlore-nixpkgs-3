From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoPatchelfHook: Use alternative interpreters in multilib envs
Date: Thu, 06 Dec 2018 02:31:35 +0000
Message-ID: <51588.r182058726@nixpkgs.nixlore.dev>
In-Reply-To: <51588@nixpkgs.nixlore.dev>
References: <51588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51588#pullrequestreview-182058726
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your PR, this is something I missed when writing the implementation in the first place.

However, as pointed out in my comments, I don't like the approach of hardcoding of the various stdenv variants into the shell hook as it makes certain assumptions on the architectures in use.
