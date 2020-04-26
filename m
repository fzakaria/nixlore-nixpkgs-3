From: "joepie91" <joepie91@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Specifying a trailing-slash-less path with nginx alias feature results in path traversal error
Date: Sun, 26 Apr 2020 10:25:29 +0000
Message-ID: <86025.c619524759@nixpkgs.nixlore.dev>
In-Reply-To: <86025@nixpkgs.nixlore.dev>
References: <86025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86025#issuecomment-619524759
X-GitHub-Login: joepie91
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Paths without trailing slashes can be useful, they just shouldn't be used with `alias`

Hm, good point, I guess that it might introduce too much unpredictable complexity to auto-append slashes only if `alias` is in use. Suppose this can be closed then.

> And I think you meant @7c6f434c, not `@raskin` :)

I copied the maintainer list from the nixpkgs expression, and prefixed each name with `@`. Isn't there a rule that maintainer identifiers in nixpkgs should match their GitHub usernames?
