From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Freeform modules
Date: Wed, 12 Aug 2020 13:19:31 +0000
Message-ID: <82743.c672865621@nixpkgs.nixlore.dev>
In-Reply-To: <82743@nixpkgs.nixlore.dev>
References: <82743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82743#issuecomment-672865621
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The freeform type doesn't seem to be visible in the generated option docs. Could we generate a line for an "option" like `"${somePrefix}.*"` there?
I think we've discussed this in an earlier pr, but I couldn't find it.

We may want to use a freeform "option" rather than a freeform type for this reason, because that provides an opportunity to provide the description string and an example.
