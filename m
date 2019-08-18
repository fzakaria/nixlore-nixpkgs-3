From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: 2.3.1 -> 2.4.0
Date: Sun, 18 Aug 2019 17:43:48 +0000
Message-ID: <66840.rc314995352@nixpkgs.nixlore.dev>
In-Reply-To: <66840.patch.0732203c3b63@nixpkgs.nixlore.dev>
References: <66840@nixpkgs.nixlore.dev> <66840.patch.0732203c3b63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66840#discussion_r314995352
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/buildbot/plugins.nix b/pkgs/development/python-modules/buildbot/plugins.nix
> @@ -11,13 +11,13 @@
>      src = fetchPypi {

I don't think a wheel is needed. `buildbot` does not depend on this plugin.
