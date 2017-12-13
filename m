From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: optionally preserve directory symlinks
Date: Wed, 13 Dec 2017 08:02:33 +0000
Message-ID: <25148.c351313349@nixpkgs.nixlore.dev>
In-Reply-To: <25148@nixpkgs.nixlore.dev>
References: <25148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25148#issuecomment-351313349
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantrinkle While i've been using dockerTools several times i am somehow drawing a mental blank on this one. 

- Could you add a short but meaningful *description* to the PR that explains this change
- Is `keepContentsDirlinks` a good name for this? It says what it does on an implementation level, but maybe this could be described more from a user perspective?
- As mentioned by others it seems unclear if both ways are needed at all. Just adding it as option because nobody quite knows doesn't seem like a good way forward. Maybe there should be a deprecation date for when only one way will be available. I guess there is no precedence for a workflow like this in nixpkgs though ;/
- *Documentation*: Can you please, please, please add something to the documentation about this option? Because otherwise it simply does not exist from a user/newbie perspective
