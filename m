From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: maintainers/scripts/update-python-libraries: cannot update babelgladeextractor
Date: Sun, 09 Feb 2020 08:40:32 +0000
Message-ID: <79411.c583820062@nixpkgs.nixlore.dev>
In-Reply-To: <79411@nixpkgs.nixlore.dev>
References: <79411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79411#issuecomment-583820062
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are a lot of improvements possible with that script, I am not sure whether we should track them here. It's an ugly way to get most of the packages to update.

By the way, you can just run `maintainers/scripts/update-python-libraries` directly, instead of using `nix run`.
