From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchGoModules: init, add consumer
Date: Mon, 14 Dec 2026 08:39:43 +0000
Message-ID: <578640.rc4910207782@nixpkgs.nixlore.dev>
In-Reply-To: <578640.rc4910140558@nixpkgs.nixlore.dev>
References: <578640@nixpkgs.nixlore.dev> <578640.rc4910140558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578640#discussion_r4910207782
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6212,6 +6212,9 @@ with pkgs;
>    # the unversioned attributes should always point to the same go version
>    go = go_1_27;

I wouldn't think so (or at least hope not), but that isn't something that would be introduced by this change either way. I may try writing a test for this at some point though, if not too burdensome it would be good to have.
