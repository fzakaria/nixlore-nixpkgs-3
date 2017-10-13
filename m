From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Fri, 13 Oct 2017 11:38:19 +0000
Message-ID: <30347.c336427786@nixpkgs.nixlore.dev>
In-Reply-To: <30347@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#issuecomment-336427786
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0001 I fully understand the benefits of a "batteries-included" client. However, on the other side there will be a lot of additional code with possible security-flows in a Bitcoin-client (or any software at all). That's why I'd love to see an overrideable list of possible plugins.

@joachifm If we are going to introduce this feature later, we will probably end up with some "legacy"-dependencies. But I'd like to look into this subject and eventually create a PR.
