From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch-git: propagate errors under --quiet
Date: Thu, 24 Jan 2019 16:04:02 +0000
Message-ID: <54543.c457251919@nixpkgs.nixlore.dev>
In-Reply-To: <54543@nixpkgs.nixlore.dev>
References: <54543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54543#issuecomment-457251919
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This propagates the error on faliure, ~but critically *does not* propagate the result values on success~ 😞 .

Edit: I think this works. Testing and simplifications welcome!
