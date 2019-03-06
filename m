From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Wed, 06 Mar 2019 02:19:33 +0000
Message-ID: <52096.c469940144@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-469940144
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This "replace all options with a config option set" is definitely a larger discussion that needs to happen. You have some great points. I'd like to hear from more people like you (ie. those much smarter than myself smiley ) on both sides of the discussion and hopefully get some sort of consensus. Have you started an RFC by chance?

Thanks, I haven't started an RFC yet, but I probably will at some point (soon?)

@aanderse @furrycatherder I've rewritten this module to have such a `config` option here: https://github.com/Infinisil/nixpkgs/blob/pr/52096/nixos/modules/services/mail/davmail.nix . What do you think?
