From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-env: init at 0.4
Date: Fri, 28 Sep 2018 07:22:10 +0000
Message-ID: <47414.c425346116@nixpkgs.nixlore.dev>
In-Reply-To: <47414@nixpkgs.nixlore.dev>
References: <47414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47414#issuecomment-425346116
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, this needs an entry in `pkgs/top-level/all-packages.nix` in order to be addressable as an attribute.
