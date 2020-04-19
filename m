From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 19 Apr 2020 20:52:23 +0000
Message-ID: <79115.c616223353@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-616223353
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

According to https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-583919917, SLNOS delivers an indefinitely maintained revert of this PR, and what they call tor-browser.

I don't think it should be reintroduced to nixpkgs.

Introducing a `firefox-esr-52-bin` could be up for discussion IMHO, if it's marked as insecure and users are much made aware of the implications of using such an abandoned version of a browser.
