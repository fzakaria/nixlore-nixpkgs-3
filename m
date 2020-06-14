From: "jktr" <jktr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nomad: "Nomad UI is not available in this binary."
Date: Sun, 14 Jun 2020 02:22:03 +0000
Message-ID: <64410.c643708183@nixpkgs.nixlore.dev>
In-Reply-To: <64410@nixpkgs.nixlore.dev>
References: <64410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64410#issuecomment-643708183
X-GitHub-Login: jktr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The nomad package for nix includes the UI since f6c47d01a4900312ac5b84f1ccc0010bed29bfd2 (v0.9.5, 2019-08-31).

Upstream includes the precompiled UI for its release commits, so unless you're planning on running a non-release commit / doing development this issue seems solved. A `nomad-bin` is thus probably not necessary, as the only releases for which we could build such a package already have the UI included in their nixpkgs version.
