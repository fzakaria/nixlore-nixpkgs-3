From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: optionally preserve directory symlinks
Date: Mon, 09 Apr 2018 21:46:30 +0000
Message-ID: <25148.c379904196@nixpkgs.nixlore.dev>
In-Reply-To: <25148@nixpkgs.nixlore.dev>
References: <25148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25148#issuecomment-379904196
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gilligan Those are very good points; I'm going to go ahead and merge, though, so that people can at least start using this if they want to.  I agree that we probably don't need to keep the old way (my guess is that it was actually a typo), so perhaps if enough people start using this, we can just eliminate the old way.
