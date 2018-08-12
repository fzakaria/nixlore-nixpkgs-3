From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectx: init at v0.5.1
Date: Sun, 12 Aug 2018 10:12:44 +0000
Message-ID: <44929.c412332272@nixpkgs.nixlore.dev>
In-Reply-To: <44929@nixpkgs.nixlore.dev>
References: <44929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44929#issuecomment-412332272
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tiny nit: The other kube utilities (kubectl, kubetail ...) appear to live mostly in `applications/networking/cluster` (and in that section in all-packages.nix as well) -- do you mind making that change?
