From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: add asOf helper
Date: Mon, 23 Jan 2017 19:12:20 +0000
Message-ID: <22058.c274586701@nixpkgs.nixlore.dev>
In-Reply-To: <22058@nixpkgs.nixlore.dev>
References: <22058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22058#issuecomment-274586701
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, as one would never use this within nixpkgs, I wish there was a more "out of band" location for it within the repo. Maybe `/lib`, which, while also the heart / deepest import, can be used to without nixpkgs so it makes some sense?

As to the arguments, they still in much flux----which makes pinning packages difficult anyways if one is pinning nixpkgs before and after my changes.

All in all, it seems like very little code to abstract over, *shrugs*. I assumed this is used in situations like https://github.com/reflex-frp/reflex-platform/blob/develop/nixpkgs/default.nix --- but in that specific example, this wouldn't exactly fit anyways?
