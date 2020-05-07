From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix guile bindings
Date: Thu, 07 May 2020 18:01:00 +0000
Message-ID: <80206.c625409459@nixpkgs.nixlore.dev>
In-Reply-To: <80206@nixpkgs.nixlore.dev>
References: <80206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80206#issuecomment-625409459
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to be a strict improvement over the status quo, as it only touches the broken part of `gnutls`. Merging for now since the author seems to be unavailable for now and the only outstanding request for changes is not terribly important. It would be nice to adopt @JohnAZoidberg's suggestion in a follow-up though if somebody wants do to that.
