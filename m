From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] owncloud: 7.0.5 -> 8.1.0
Date: Tue, 14 Jul 2015 21:04:10 +0000
Message-ID: <8740.c121386339@nixpkgs.nixlore.dev>
In-Reply-To: <8740@nixpkgs.nixlore.dev>
References: <8740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8740#issuecomment-121386339
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer can you confirm that it is working with the nixos module, with clean install, I packaged owncloud 8 locally a few days back.. but I was not able make it work yet as a service, I will continue my work this weekend (If I find time), and my version(s) of owncloud(s) is using my-not-yet-pushed nginx abstraction layer... I can speed things up a bit, but before this weekend there will be little or no progress.
Also, I would suggest to make a seperate package for owncloud 7.\* and owncloud 8.*
