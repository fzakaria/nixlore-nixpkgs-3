From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddclient: add configFile option
Date: Sun, 21 Aug 2016 11:38:50 +0000
Message-ID: <17860.c241252644@nixpkgs.nixlore.dev>
In-Reply-To: <17860@nixpkgs.nixlore.dev>
References: <17860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17860#issuecomment-241252644
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tomberek see https://github.com/NixOS/nix/issues/8; I'm unsure whether it is being actively worked on. It's a difficult problem, for sure, esp. in its most general form. 

I think JIT generation of configs is an acceptable work-around for the specific case of daemons that only accept secrets as embedded strings, but I don't know of a service that actually does that.
