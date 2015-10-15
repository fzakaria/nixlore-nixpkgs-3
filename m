From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby, bundix: bundlerEnv-based packages installs Gemfiles in ~/.nix-profile
Date: Thu, 15 Oct 2015 21:38:13 +0000
Message-ID: <10177.c148528090@nixpkgs.nixlore.dev>
In-Reply-To: <10177@nixpkgs.nixlore.dev>
References: <10177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10177#issuecomment-148528090
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed this one recently. I'm not sure why it's valid that gemfiles are installed in my .nix-profile as I won't ever call on them directly (I don't think).  

I'd be interested in knowing if there was a better solution rather than my naive attempt referenced, which just renames the installed Gemfiles to Gemfile-${name}, which avoids the conflict.
