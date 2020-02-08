From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `services.phpfpm.pools.<name>.phpEnv` values are not quoted
Date: Sat, 08 Feb 2020 11:54:44 +0000
Message-ID: <79469.c583729851@nixpkgs.nixlore.dev>
In-Reply-To: <79469@nixpkgs.nixlore.dev>
References: <79469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79469#issuecomment-583729851
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse I don’t, I’ve not used php-fpm much and only discovered this through experimentation.   

Perhaps usage of `—test` ([manpage](http://manpages.ubuntu.com/manpages/precise/en/man8/php5-fpm.8.html)) could be added to validate the configurations, like the nginx module does?
