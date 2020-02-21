From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: made phantomjs2 optional
Date: Fri, 21 Feb 2020 17:32:19 +0000
Message-ID: <80666.c589754676@nixpkgs.nixlore.dev>
In-Reply-To: <80666@nixpkgs.nixlore.dev>
References: <80666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80666#issuecomment-589754676
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can find it in `nixos/doc/manual/release-notes/rl-2009.xml` (probably add it to `Backward Incompatibilities`). You can test the change by running `nix build --print-build-logs -f nixos/release.nix --arg supportedSystems '[ builtins.currentSystem ]' --option builders '' manual` and then `$BROWSER result/share/doc/nixos/release-notes.html`.
