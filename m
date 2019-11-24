From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vagrant: 2.2.5 -> 2.2.6
Date: Sun, 24 Nov 2019 13:28:24 +0000
Message-ID: <72945.rc349924022@nixpkgs.nixlore.dev>
In-Reply-To: <72945.rc349867342@nixpkgs.nixlore.dev>
References: <72945@nixpkgs.nixlore.dev> <72945.rc349867342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72945#discussion_r349924022
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/vagrant/gemset.nix b/pkgs/development/tools/vagrant/gemset.nix
> @@ -266,58 +314,18 @@
> [...]
> -  rspec-support = {
> -    source = {
> -      remotes = ["https://rubygems.org"];
> -      sha256 = "10vf3k3d472y573mag2kzfsfrf6rv355s13kadnpryk8d36yq5r0";
> -      type = "gem";
> -    };
> -    version = "3.5.0";
> -  };

Didn't add those to the Gemfile I used to generate `gemset.nix`. We don't run the tests anyway, so no reason to keep it, right?
