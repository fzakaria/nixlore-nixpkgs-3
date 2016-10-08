From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Bundler env bins
Date: Sat, 08 Oct 2016 21:44:53 +0000
Message-ID: <19180.c252450175@nixpkgs.nixlore.dev>
In-Reply-To: <19180@nixpkgs.nixlore.dev>
References: <19180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19180#issuecomment-252450175
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So right now the `gemdir` just takes the directory path where the Gemfile and friends are located. I converted a bunch of derivations but more are available for conversion.

The bins are including bundler again by default as I was hitting some issues on some packages. So if you want to limit the bins the only option is to use the pname or remove during postInstall.

I think this PR is ready to be merged, let me know if you see any major blockers.
