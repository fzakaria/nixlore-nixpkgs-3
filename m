From: "bdesham" <bdesham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] weechat-autojoin: init at 0.3.1; weechat-text-item: init at 0.9
Date: Sun, 25 Aug 2019 23:31:11 +0000
Message-ID: <66786.c524673470@nixpkgs.nixlore.dev>
In-Reply-To: <66786@nixpkgs.nixlore.dev>
References: <66786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66786#issuecomment-524673470
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar I created a mk-weechat-script.nix file that contains a function with all of the common code. If this seems like a good approach then I will add some documentation of how the function can be used.

The way I’m injecting `stdenv` and `fetchFromGitHub` into the function feels extremely awkward right now. I’d appreciate any advice on how to make that more natural.
