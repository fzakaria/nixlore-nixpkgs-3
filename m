From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nzbget: fix broken service, as well as some improvements
Date: Mon, 22 Apr 2019 14:23:36 +0000
Message-ID: <60019.c485431701@nixpkgs.nixlore.dev>
In-Reply-To: <60019@nixpkgs.nixlore.dev>
References: <60019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60019#issuecomment-485431701
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thanks for the cleanup!

I tried adding [a simple nixos test](https://gist.github.com/flokli/f0b5dd448e80c58546b0a4cecf622f05), but couldn't get it to work…

Also noticed there wasn't any output logged. Maybe something is wrong with how configuration is passed to it?
