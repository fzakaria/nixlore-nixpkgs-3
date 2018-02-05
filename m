From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Wrapped ${mailbox.name} in "s to allow for space in mailbox names.
Date: Mon, 05 Feb 2018 20:56:44 +0000
Message-ID: <34629.r94139281@nixpkgs.nixlore.dev>
In-Reply-To: <34629@nixpkgs.nixlore.dev>
References: <34629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34629#pullrequestreview-94139281
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Shouldn't an additional [`escape [ ''"'' ]`](https://github.com/NixOS/nixpkgs/blob/master/lib/strings.nix#L204) be applied?
