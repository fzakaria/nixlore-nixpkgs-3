From: "Gerschtli" <Gerschtli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidprompt: init at 2018-05-21
Date: Wed, 18 Sep 2019 13:55:03 +0000
Message-ID: <66429.c532695467@nixpkgs.nixlore.dev>
In-Reply-To: <66429@nixpkgs.nixlore.dev>
References: <66429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66429#issuecomment-532695467
X-GitHub-Login: Gerschtli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As liquidprompt needs to be sourced instead of executed (see missing executable bit) this file definitly does not belong into `$out/bin`.

What files would you add to the package and where? Personally, I don't really see the advantages of putting default configs into the package as the majority will define their own config. And if you need a reference, you will be better of with reading the README of liquidprompt.
