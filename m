From: "mehlon" <mehlon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Session Messenger
Date: Sun, 10 May 2020 18:51:21 +0000
Message-ID: <81927.c626372028@nixpkgs.nixlore.dev>
In-Reply-To: <81927@nixpkgs.nixlore.dev>
References: <81927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81927#issuecomment-626372028
X-GitHub-Login: mehlon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bqv you can use my in-progress pull request https://github.com/NixOS/nixpkgs/pull/83698 , which currently extracts the pre-built AppImage.
Just clone the repository, checkout the `session-manager` branch, and run `nix-env -iA session-desktop -f .` in the repository directory.
