From: "jokogr" <jokogr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nitrokey-app: init at 0.4.0
Date: Mon, 08 Aug 2016 18:55:19 +0000
Message-ID: <17554.c238339916@nixpkgs.nixlore.dev>
In-Reply-To: <17554@nixpkgs.nixlore.dev>
References: <17554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17554#issuecomment-238339916
X-GitHub-Login: jokogr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You could try with `fetchFromGitHub` instead of `fetchgit`, I guess. Here's [an example](https://github.com/NixOS/nixpkgs/blob/5915716f134ecc3316983c59d48aea92d92f5c07/pkgs/applications/networking/syncthing/default.nix).
