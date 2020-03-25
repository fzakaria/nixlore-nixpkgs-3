From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-babel: 0.12.2 -> 1.0.0
Date: Wed, 25 Mar 2020 13:45:30 +0000
Message-ID: <83314.c603847911@nixpkgs.nixlore.dev>
In-Reply-To: <83314@nixpkgs.nixlore.dev>
References: <83314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83314#issuecomment-603847911
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did you actually run `nix-review`? I tried to verify, but the build of `python38.pkgs.flask_sqlalchemy` failed because of this update.

@timokau I didn't see ``flask_sqlalchemy`` in the dependencies when running ``nixpkgs-review pr 83314`` (see above).
