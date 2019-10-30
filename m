From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbdime: init at 1.0.6
Date: Wed, 30 Oct 2019 06:41:10 +0000
Message-ID: <61606.c547759783@nixpkgs.nixlore.dev>
In-Reply-To: <61606@nixpkgs.nixlore.dev>
References: <61606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61606#issuecomment-547759783
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto turns out the poetry pkg had to deal with jsonschema issue too. They resolved by making local nix derivation. I `callPackage` on this unlisted derivation. Let me know what you think..?
