From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add sstp client.
Date: Fri, 30 Jan 2015 19:11:13 +0000
Message-ID: <6064.c72253492@nixpkgs.nixlore.dev>
In-Reply-To: <6064@nixpkgs.nixlore.dev>
References: <6064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6064#issuecomment-72253492
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've amended the commit to use $(out) in configureFlags (BTW - why does this work when $out doesn't?)
