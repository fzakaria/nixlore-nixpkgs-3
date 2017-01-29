From: "RonnyPfannschmidt" <RonnyPfannschmidt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: create a fetchpypi function thats using blake2b for the crypto hash (python)
Date: Sun, 29 Jan 2017 11:11:08 +0000
Message-ID: <21637.c275907250@nixpkgs.nixlore.dev>
In-Reply-To: <21637@nixpkgs.nixlore.dev>
References: <21637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21637#issuecomment-275907250
X-GitHub-Login: RonnyPfannschmidt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 most pypi servers have some form of simple redirect as far as i recall, perhaps you can get by with a sinmple fetchurl wrapper as well

an pip using function would be still nice as building block for complex setups
