From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firewall: Always use global firewall.allowed rules
Date: Mon, 19 Nov 2018 00:34:05 +0000
Message-ID: <50641.c439740673@nixpkgs.nixlore.dev>
In-Reply-To: <50641@nixpkgs.nixlore.dev>
References: <50641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50641#issuecomment-439740673
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I see my mistake now.

I'm not so sure about this change though, it adds even more duplication to this script, which has a lot of similar calls to begin with.
