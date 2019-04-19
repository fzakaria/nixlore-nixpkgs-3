From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: moviepy is broken in 19.03
Date: Fri, 19 Apr 2019 01:37:11 +0000
Message-ID: <59857.c484740823@nixpkgs.nixlore.dev>
In-Reply-To: <59857@nixpkgs.nixlore.dev>
References: <59857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59857#issuecomment-484740823
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the package was updated in #55757 but the list of its dependencies was not.
I fixed it in #59862
