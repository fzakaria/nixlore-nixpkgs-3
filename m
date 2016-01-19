From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] activation-script module: add environment.usrbinenv option
Date: Tue, 19 Jan 2016 19:35:05 +0000
Message-ID: <12481.c172961359@nixpkgs.nixlore.dev>
In-Reply-To: <12481@nixpkgs.nixlore.dev>
References: <12481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12481#issuecomment-172961359
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra but do we want to? it'll only lead to further myopia and ease of breaking other ecosystems that NixOS folk can't test easily on. Most of nixpkgs and the dependencies tracked by Nix proper seem manageable, but I just see no reason to favor defaulting to something nonstandard and allowing people to implicitly depend on non-standard behavior when we already have a big problem with the linux folks breaking other platforms all the time. It's not that I think this will majorly affect that pain in one way or another, but I also don't see why we'd go out of our way to make it easier to do.
