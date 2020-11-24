From: "floehopper" <floehopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rails: init at 6.0.1
Date: Tue, 24 Nov 2020 19:31:06 +0000
Message-ID: <74925.c733187428@nixpkgs.nixlore.dev>
In-Reply-To: <74925@nixpkgs.nixlore.dev>
References: <74925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74925#issuecomment-733187428
X-GitHub-Login: floehopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I use bundlerEnv to work with rails at work, and tbh I'm not sure if would be useful to add rails as regular expression to nixpkgs.
> 
> The only but not minor benefit would be to be able to execute `rails new` when you start a fresh new project. Once the project is created, you don't need it anymore. Right now you have to workaround this creating a `Gemfile` with only rails, then `bundix` + `nix-shell` + `rails new` and `bundix` + `nix-shell` again for the new `Gemfile`, which is a bit of a PAIN :)

@waiting-for-dev: Have you found a way round the above? I'm still using the workaround you mention above.
