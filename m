From: "xbreak" <xbreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Support for private subversion repositories
Date: Mon, 13 May 2019 14:40:03 +0000
Message-ID: <61457.c491850641@nixpkgs.nixlore.dev>
In-Reply-To: <61457@nixpkgs.nixlore.dev>
References: <61457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61457#issuecomment-491850641
X-GitHub-Login: xbreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra: That's understandable. It's also not a big problem either for us since we can provide a solution in our overlay in the meantime.

When you say "fetching is done in the context of the calling user", how does that work with the nixbld* users? Wouldn't the credentials have to be provided to all of them?

Thanks!
