From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium/plugins: use jq for extracting the Flash version
Date: Thu, 18 Feb 2016 20:29:46 +0000
Message-ID: <13094.c185902393@nixpkgs.nixlore.dev>
In-Reply-To: <13094@nixpkgs.nixlore.dev>
References: <13094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13094#issuecomment-185902393
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I would much rather see tools like `jq` or [`jshon`](http://kmkeen.com/jshon/) used for these tasks. We already use `jshon` in `pkgs/build-support/docker/default.nix`.
