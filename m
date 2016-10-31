From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools introduced breaking changes?
Date: Mon, 31 Oct 2016 14:32:51 +0000
Message-ID: <20016.c257309371@nixpkgs.nixlore.dev>
In-Reply-To: <20016@nixpkgs.nixlore.dev>
References: <20016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20016#issuecomment-257309371
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adnelson thanks for your elaborations. I remain confused about the naming. You say the `name` attribute is a nix thing and not necessarily related to the docker concept of `repository:tag`.

So if `name` is indeed not necessarily directly related to `repository:tag` - lets say what I want to get is `foobar.com/blah:something` - how do I specify this to `buildImage` then? 

Sorry if I'm missing something obvious here :)
