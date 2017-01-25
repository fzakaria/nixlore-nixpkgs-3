From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Wed, 25 Jan 2017 14:07:32 +0000
Message-ID: <22058.c275116299@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-275116299
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@copumpkin Sorry I can't come up with a good argument---tbh in programming as everywhere else my design/aesthetic concerns are gut instincts  only receiving a post-hoc rationalization. The best I could come up with was where the `asOf` happened to coincide with the current version, extra work would be needed, but in a post-channels world that may well be not the case.

This is why I don't want my concerns to actually block this :)

> What would being a NixOS helper change though? I don't want to set it on a module level because then I can't control it in a fine-grained manner.

I think NixOS should definitely work with multiple nixpkgs---we can think about this separate from this patch though
