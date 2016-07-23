From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add a stdenv that doesn't depend on GCC
Date: Sat, 23 Jul 2016 13:43:40 +0000
Message-ID: <7118.c234718908@nixpkgs.nixlore.dev>
In-Reply-To: <7118@nixpkgs.nixlore.dev>
References: <7118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7118#issuecomment-234718908
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i can also see this being of use for situations like building a x86_64-linux derivation from darwin, writeText doesnt care about what os it gets ran on
