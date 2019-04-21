From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prometheus-statsd-exporter: 0.4.0 -> 0.9.0
Date: Sun, 21 Apr 2019 23:42:41 +0000
Message-ID: <59983.c485290908@nixpkgs.nixlore.dev>
In-Reply-To: <59983@nixpkgs.nixlore.dev>
References: <59983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59983#issuecomment-485290908
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it also makes sense to remove the [prometheus-statsd-bridge alias](https://github.com/NixOS/nixpkgs/blob/6cc43add3f023abf0d32fe968503683e005c7ff9/pkgs/top-level/aliases.nix#L256) now because the package really has become a different thing.
