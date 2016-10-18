From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: how to subscribe to security advisory notices for nixpkgs / nixos?
Date: Tue, 18 Oct 2016 11:04:32 +0000
Message-ID: <13515.c254475691@nixpkgs.nixlore.dev>
In-Reply-To: <13515@nixpkgs.nixlore.dev>
References: <13515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13515#issuecomment-254475691
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Fix from this morning, October 18, to be released to 16.09 and unstable once hydra builds:
- https://github.com/NixOS/nixpkgs/pull/19634 Fixes a security hole that could be exploited for a denial of service attack against a tor client, relay, hidden service, or authority. Details at https://trac.torproject.org/projects/tor/ticket/20384.
