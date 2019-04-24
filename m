From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google Cloud image breaks sudo on upgrade to 19.03
Date: Wed, 24 Apr 2019 20:04:19 +0000
Message-ID: <60177.c486404423@nixpkgs.nixlore.dev>
In-Reply-To: <60177@nixpkgs.nixlore.dev>
References: <60177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60177#issuecomment-486404423
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer I'm not sure I understand. I'm just using a pre-built image, where the configuration.nix is just including the `google-image-config.nix` file (which does specify that option in the `nixos-unstable` branch, it's part of the commit that removes the Google Accounts service).
