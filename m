From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] PHP: Make the default package more sane [v3]
Date: Sun, 05 Apr 2020 14:24:31 +0000
Message-ID: <83896.rc403708962@nixpkgs.nixlore.dev>
In-Reply-To: <83896.rc401378257@nixpkgs.nixlore.dev>
References: <83896@nixpkgs.nixlore.dev> <83896.rc401378257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83896#discussion_r403708962
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
> @@ -592,41 +583,17 @@ let
> [...]
> -      repo = "pthreads";
> -      rev = "4d1c2483ceb459ea4284db4eb06646d5715e7154";
> -      sha256 = "07kdxypy0bgggrfav2h1ccbv67lllbvpa3s3zsaqci0gq4fyi830";
> -    };
> -
> -    buildInputs = with pkgs; [ pcre2.dev ];
> -  };
> -

I propose to do this in a followup PR. No need to delay this PR any further :-)
