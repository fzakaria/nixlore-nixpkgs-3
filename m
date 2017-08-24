From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tor: default of IsolateClientAddr in SocksPort was inverted
Date: Thu, 24 Aug 2017 11:56:40 +0000
Message-ID: <28522.c324614491@nixpkgs.nixlore.dev>
In-Reply-To: <28522@nixpkgs.nixlore.dev>
References: <28522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28522#issuecomment-324614491
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@oxij sounds right.  At first glance I didn't realize this pr replaced one option with another ... so the point of this PR is not to remove client isolation per se, but to fix a mistake on the assumption that the faster variant was intended to disable client isolation to begin with. That's how I read it initially, anyway.
