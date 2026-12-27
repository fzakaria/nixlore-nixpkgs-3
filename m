From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: MetadataCheck related build failures
Date: Sun, 27 Dec 2026 18:57:55 +0000
Message-ID: <608011.c8127998043@nixpkgs.nixlore.dev>
In-Reply-To: <608011@nixpkgs.nixlore.dev>
References: <608011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608011#issuecomment-8127998043
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has there been discussion of adding support for skipping some checks rather than the entire metadata check? It looks like we're adding some hacks [such as this](https://github.com/NixOS/nixpkgs/pull/608045#discussion_r5067823725) to be able to check the version without checking the name.
