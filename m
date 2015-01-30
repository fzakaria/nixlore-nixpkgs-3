From: "ts468" <ts468@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update EFL and Enlightenment
Date: Fri, 30 Jan 2015 18:21:55 +0000
Message-ID: <6003.c72245855@nixpkgs.nixlore.dev>
In-Reply-To: <6003@nixpkgs.nixlore.dev>
References: <6003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6003#issuecomment-72245855
X-GitHub-Login: ts468
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl, thanks, but could you maybe explain why that error surprises you? How should cc know about the location of the headers of the efl library? Are you using that command in a nix-shell environment or similar? Otherwise I would expect that you would have to either manually specify all include paths or use something like pkgconfig.
