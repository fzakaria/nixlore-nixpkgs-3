From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libindicator: Fix indicator path
Date: Wed, 12 Feb 2020 03:09:15 +0000
Message-ID: <79832.c585001045@nixpkgs.nixlore.dev>
In-Reply-To: <79832@nixpkgs.nixlore.dev>
References: <79832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79832#issuecomment-585001045
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@worldofpeace  fixed
@jtojnar there are no such programs in nixpkgs repo, anyway, if they were, they would not build, since indicatorpath pointed to libdir, and it to the libindicator folder in /nix/store
