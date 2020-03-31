From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost17x: 1.7.1 -> 1.7.2
Date: Tue, 31 Mar 2020 08:56:40 +0000
Message-ID: <83419.c606492010@nixpkgs.nixlore.dev>
In-Reply-To: <83419@nixpkgs.nixlore.dev>
References: <83419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83419#issuecomment-606492010
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I left untouched the rippled-validator-keys-tool package which still uses boost167, the update of that package will be in another PR (although i don't promise anything).

This builds fine for me. let's see what the bot says.

@GrahamcOfBorg build rippled-validator-keys-tool rippled

Edit: It seems it still fails so  I have to take care of rippled-validator-keys-tool within this PR. So it is a work in progress...
