From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Tue, 05 Mar 2019 04:05:21 +0000
Message-ID: <52096.c469529003@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-469529003
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil The options I added are the *bare* minimum required to operate the service and nothing more (except extraConfig, of course).

I've followed the conversations about reducing options which exist for no reason other than "because I can add them" and understand the problem. I've looked at some of the modules I have written and wish I understood these problems back then... but in this scenario I feel like all these options are justified.

I'll take a look at your linked PR to analyze what you did, but I think that absolutely required options for a service to run should still be listed individually, no?
