From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [meta] The perfect ruby development platforms
Date: Thu, 01 Mar 2018 18:32:53 +0000
Message-ID: <13945.c369686427@nixpkgs.nixlore.dev>
In-Reply-To: <13945@nixpkgs.nixlore.dev>
References: <13945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13945#issuecomment-369686427
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've spent the last few days trudging through outdated information about Ruby on Nix. I have yet to get things working quite the way I want. I'm fairly new to Nix, but experienced with Ruby. I'd like to help the situation, but I don't know how.

Some short notes on what I've found (and not found):

* Bundix seems to work, even though the last commit was 3 years ago.
* Gitlab is holding `bundler` to an outdated version. I think this is unacceptable.
* Writing a Nix expression that packages a Ruby web app (non-rails) has been non-trivial and previous art is scant even for Rails.
* I have yet to figure out how to *run* such an app, after packaging.
