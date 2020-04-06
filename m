From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mediawiki: allow using default extensions
Date: Mon, 06 Apr 2020 00:09:33 +0000
Message-ID: <83436.r387878569@nixpkgs.nixlore.dev>
In-Reply-To: <83436@nixpkgs.nixlore.dev>
References: <83436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83436#pullrequestreview-387878569
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@mmilata one thing I came to regret about the `mediawiki` module is that `extensions` and `skins` are handled in the module, instead of the package. I've recently realized that allowing allowing a mechanism for customizing packages makes for a much stronger module, as opposed to providing those customizations on the package from inside the module.

That being said... the way this module currently is setup, this is a very nice addition and based on the assumption you have properly tested this I approve :+1: 

It would be nice to get approval from @redvers too, but if he doesn't reply back in a day or two just ping me and I'll merge. Thanks for your work on this :tada:

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
