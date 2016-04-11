From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] input-methods: add documentation
Date: Mon, 11 Apr 2016 21:31:28 +0000
Message-ID: <14602.c208571783@nixpkgs.nixlore.dev>
In-Reply-To: <14602@nixpkgs.nixlore.dev>
References: <14602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14602#issuecomment-208571783
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this. It's to the point and practical, makes sense even to a non-user. If I were to pick a nit (obligatory, right?), it'd be that `nix-env -f '<nixpkgs>'` is strictly unnecessary (or ought to be).

EDIT: also, if you decide to update the PR, could you use a more descriptive commit subject? Like `manual: add chapter on input methods` or something to that effect, that way it's immediately clear to someone reading the history that this change does not pertain to the package per se.
