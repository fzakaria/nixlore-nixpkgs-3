From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `disabledModules = [ "services/mail/rspamd.nix" ]` evaluation error
Date: Fri, 23 Feb 2018 21:43:21 +0000
Message-ID: <35286.c368147009@nixpkgs.nixlore.dev>
In-Reply-To: <35286@nixpkgs.nixlore.dev>
References: <35286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35286#issuecomment-368147009
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the removal of the rmilter module I guess this issue's symptoms will vanish :) and as it sounds like newer nix version change the error message to point to the correct file, I guess there's no use leaving this issue open now. Thanks! :)

For the changes to the rspamd module, I noticed only too late (ie. after the email was sent) that my wording was too vague: they have already been merged as of https://github.com/NixOS/nixpkgs/commit/70a085b62f5d02cd73235430270759dbce39b7c8, I'm just waiting for 18.03 so that the server (which I keep on stable-with-specific-module-changes) can just remove this module replacement (that broke my unstable-following laptop) :)
