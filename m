From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: init as package
Date: Tue, 16 Oct 2018 18:21:31 +0000
Message-ID: <48122.rc225654525@nixpkgs.nixlore.dev>
In-Reply-To: <48122.patch.b7a07313cc72@nixpkgs.nixlore.dev>
References: <48122@nixpkgs.nixlore.dev> <48122.patch.b7a07313cc72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48122#discussion_r225654525
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.codeName b/.codeName
> @@ -0,0 +1 @@
> +Koi

Please don't use camelCase filenames. Also, does this really have to be in the root directory of the repository?
