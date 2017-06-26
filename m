From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Mon, 26 Jun 2017 17:30:48 +0000
Message-ID: <26805.c311127491@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#issuecomment-311127491
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@0xABAB Many of those latter changes might be good changes to make, but are out of scope of this PR. As others have said, it's probably already too big! `cc-wrapper` is very old part of nixpkgs, and while I have relatively few qualms about changing old code, if I got caught up with every last improvement I'd never finish the cross compilation stuff.

If you would like to fix prior style and hardening points in a separate PR, that would be great! But for this PR I'd prefer if you kept to reviewing code I actually am modifying. [That if e.g. I change every occurrence of something but one, pointing out I missed the last is obviously fair game.]
