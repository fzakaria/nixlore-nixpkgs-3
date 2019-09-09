From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konsole is slow to start, stats too many icons
Date: Mon, 09 Sep 2019 18:40:31 +0000
Message-ID: <67691.c529612209@nixpkgs.nixlore.dev>
In-Reply-To: <67691@nixpkgs.nixlore.dev>
References: <67691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67691#issuecomment-529612209
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think what we need is the capability in `makeWrapper` and similar to add to a list-type variable only if the value is not already inside.
