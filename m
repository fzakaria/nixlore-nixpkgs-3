From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: add ruby.withPackages
Date: Wed, 08 May 2019 09:56:11 +0000
Message-ID: <61114.rc281997055@nixpkgs.nixlore.dev>
In-Reply-To: <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
References: <61114@nixpkgs.nixlore.dev> <61114.patch.28d7e50466b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61114#discussion_r281997055
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ruby-modules/with-packages/Gemfile b/pkgs/development/ruby-modules/with-packages/Gemfile
> @@ -0,0 +1,71 @@
> [...]
> +  gem 'mini_magick'
> +  gem 'msgpack'
> +  gem 'mysql'
> +  gem 'mysql2'
> +  gem 'ncursesw'
> +  gem 'netrc'
> +  gem 'net-scp'
> +  gem 'net-ssh'

```suggestion
  gem 'net-ssh'
  gem 'nokogiri'
```
you forgot the most important one :p
