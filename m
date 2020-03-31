From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Tue, 31 Mar 2020 21:50:41 +0000
Message-ID: <74942.c606895887@nixpkgs.nixlore.dev>
In-Reply-To: <74942@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#issuecomment-606895887
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this go to staging?

Yes, it appears to rebuild the world (not just on darwin). I think we can stand a mass rebuild just on darwin though.
