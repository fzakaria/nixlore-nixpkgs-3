From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 0.33.5 -> 0.33.6
Date: Fri, 05 Oct 2018 09:11:18 +0000
Message-ID: <47880.c427297884@nixpkgs.nixlore.dev>
In-Reply-To: <47880@nixpkgs.nixlore.dev>
References: <47880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47880#issuecomment-427297884
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@srhb Thank you for the merge and backport to 18.09!

For 18.03, I guess you wanted to link https://github.com/NixOS/nixpkgs/pull/47273 ?

Then you're right, it has not been backported to 18.03… I think because no one requested it? At least it wasn't a conscious choice from me :) Currently 18.03 is at 0.33.3.1 (so ready to accept #47273), and both PRs are bugfix release whose only potential backwards-compat changes are changes to the log format, which I guess we can safely break.

So I'd be in favor of backporting both this and #47273 to 18.03. @Ralith @Mic92, any opinions on that?
