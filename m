From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Proposal: Engineering a Common "Plugin" Infrastructure
Date: Sun, 21 Apr 2019 18:23:46 +0000
Message-ID: <59344.c485272194@nixpkgs.nixlore.dev>
In-Reply-To: <59344@nixpkgs.nixlore.dev>
References: <59344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59344#issuecomment-485272194
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@coreyoconnor The reason I "separated" it was because on a cursory look I didn't see an implementation of handling plugins - hence: "No implementation". If it had an implementation I would have listed it under the rest. (This is just a comment on that and not really addressing anything else.)

Edit: which is to say, it has plugins, there is just no implementation of handling them in nixpkgs. Though now that I think about it, the list might get really long if we start considering everything everywhere that takes plugins. :P - which doesn't mean that I think we *shouldn't* consider everything. However, I guess after the first 20 or 30 examples it will be time to start trying to figure out archetypes.
