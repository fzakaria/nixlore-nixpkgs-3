From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Mutable users vs authorizedKeysFiles
Date: Sun, 02 Jun 2019 17:17:41 +0000
Message-ID: <42526.r244634931@nixpkgs.nixlore.dev>
In-Reply-To: <42526@nixpkgs.nixlore.dev>
References: <42526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42526#pullrequestreview-244634931
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

:+1: on the change in principle.

I wonder if a special option like `users.mutableUserSshKeys` that defaults on the value of `users.mutableUsers` might make sense for people depending on the old behaviour with `users.mutableUsers` turned on. Or at least mention changing `services.openssh.authorizedKeysFiles` in the release notes, which we btw also need since this is a breaking change.
