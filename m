From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Use mkEnableOption throughout Nixos where appropriate
Date: Mon, 12 Sep 2016 07:13:23 +0000
Message-ID: <18526.c246266426@nixpkgs.nixlore.dev>
In-Reply-To: <18526@nixpkgs.nixlore.dev>
References: <18526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18526#issuecomment-246266426
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I (very opinionated) think such abstractions do more harm than good. I don't mind a little verbosity (no logic, just parameters) for sake of less abstraction.

But having said that, this one is not too bad and it's mostly self explainatory once the definition of the function is looked up.

+0
