From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sensu-go-agent: 5.14.1 -> 5.18.1
Date: Mon, 16 Mar 2020 04:54:15 +0000
Message-ID: <82579.c599344537@nixpkgs.nixlore.dev>
In-Reply-To: <82579@nixpkgs.nixlore.dev>
References: <82579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82579#issuecomment-599344537
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are three distinct packages built from a single upstream source, so this is sufficient to update them all but the title is a little misleading. Normally I use `sensu-go: ...` for the commit message.

As for the update, it builds, and I didn't see anything interesting in the change log but I also haven't had a chance to test it yet.
