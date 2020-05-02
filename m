From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: reuse individual fonts
Date: Sat, 02 May 2020 11:48:18 +0000
Message-ID: <86459.c622941222@nixpkgs.nixlore.dev>
In-Reply-To: <86459@nixpkgs.nixlore.dev>
References: <86459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86459#issuecomment-622941222
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I chose (2) and reverted back to the original PR. Yeah, I think a proper attributeset like pythonPackages would be the other options, but like you said, automating that is nontrivial and the added value is rather minimal, basically non-existent, only some possible ease of use.

So, this should be now in the state you originally approved (some minor fixes to comments and meta attribute), unless I messed something up.
