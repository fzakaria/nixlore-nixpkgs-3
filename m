From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Work on Haskell GHC wrapping.
Date: Fri, 10 Oct 2014 17:03:34 +0000
Message-ID: <4455.c58684655@nixpkgs.nixlore.dev>
In-Reply-To: <4455@nixpkgs.nixlore.dev>
References: <4455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4455#issuecomment-58684655
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know much about haste-comiler, I'm afraid. I guess I would start by having the easiest possible haste builder available in a separate expression -- without any re-use at all -- and start using that to actually build packages.
