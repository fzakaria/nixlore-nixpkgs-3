From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv4: init at 4.0.0
Date: Mon, 26 Nov 2018 12:02:21 +0000
Message-ID: <51027.r178253836@nixpkgs.nixlore.dev>
In-Reply-To: <51027@nixpkgs.nixlore.dev>
References: <51027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51027#pullrequestreview-178253836
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for adding this! :+1: 

On a side note: do you know how to fix the broken Darwin build? I don't know enough about Nix on darwin, but in case we don't get this fixed, I'd temporarily disable `darwin` support in `meta.platforms` :)
