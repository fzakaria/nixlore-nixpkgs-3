From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Sun, 02 Feb 2020 23:39:04 +0000
Message-ID: <79115.c581190659@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-581190659
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

![DeepinScreenshot_select-area_20200203003811](https://user-images.githubusercontent.com/183879/73617300-7dfdc380-461d-11ea-972e-3799860a111c.png)

~~It might be this broke the profile directories.~~

~~Edit: The profile handling should be in wrapper.nix, and shouldn't have changed: https://github.com/NixOS/nixpkgs/pull/67924~~

Edit: I forgot to run firefox through the wrapper, with that, it seems to be fine.
