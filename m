From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elmPackages.{elm,elm-test}: 0.19.2 -> 0.19.3
Date: Sat, 19 Dec 2026 19:28:00 +0000
Message-ID: <588358.rc4989569248@nixpkgs.nixlore.dev>
In-Reply-To: <588358.rc4989485060@nixpkgs.nixlore.dev>
References: <588358@nixpkgs.nixlore.dev> <588358.rc4989485060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588358#discussion_r4989569248
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prometheus-alertmanager/registry.dat b/pkgs/by-name/pr/prometheus-alertmanager/registry.dat

yes. We now have several copies of this which is less than ideal. We can do with just one. But ideally we would first address the question of elm compiler version consistency accross packages as it's sort of related.
