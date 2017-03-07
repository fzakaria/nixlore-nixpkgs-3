From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gplates: use boost 160
Date: Tue, 07 Mar 2017 00:37:44 +0000
Message-ID: <23489.c284582326@nixpkgs.nixlore.dev>
In-Reply-To: <23489@nixpkgs.nixlore.dev>
References: <23489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23489#issuecomment-284582326
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You also need to change the attribute name in `pkgs/applications/science/misc/gplates/default.nix` from `boost159` to `boost`.
