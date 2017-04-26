From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Basic Darwin->Darwin cross support
Date: Wed, 26 Apr 2017 02:06:12 +0000
Message-ID: <25047.c297216655@nixpkgs.nixlore.dev>
In-Reply-To: <25047@nixpkgs.nixlore.dev>
References: <25047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25047#issuecomment-297216655
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Uh I was using this in conjunction with @shlevy's impure iOS stuff on darwin. As I found when I added the last commit adding some darwin tests, more work will be needed to test end-to-end purely :(. I'll get to that, though.

If you want, try building `buildPackages.binutils` on darwin and linking by hand or something.
