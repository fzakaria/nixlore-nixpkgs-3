From: "alkeryn" <alkeryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Access system level option from profile level overlays
Date: Fri, 30 Aug 2019 16:40:14 +0000
Message-ID: <67636.c526668608@nixpkgs.nixlore.dev>
In-Reply-To: <67636@nixpkgs.nixlore.dev>
References: <67636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67636#issuecomment-526668608
X-GitHub-Login: alkeryn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh The thing is that it isn't possible to go the other way arround for what i'm trying to do...
the only way is to access a system level option from the overlay
And a more elegant way to do that than creating a file that contain nix and importing it would have been more elegant.
