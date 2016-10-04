From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] searx: fix pyopenssl version
Date: Tue, 04 Oct 2016 20:23:54 +0000
Message-ID: <19218.rc81845141@nixpkgs.nixlore.dev>
In-Reply-To: <19218.patch.23913912c387@nixpkgs.nixlore.dev>
References: <19218@nixpkgs.nixlore.dev> <19218.patch.23913912c387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19218#discussion_r81845141
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/searx.patch b/pkgs/development/python-modules/searx.patch
> @@ -16,7 +16,8 @@ index 0d2f61b..46481b3 100644
>   pyasn1-modules==0.0.8

you might as well just get rid of the versions instead of modifying them.
