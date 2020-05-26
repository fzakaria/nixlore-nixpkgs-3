From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] chatterino2: unstable-2019-05-11 -> 2.1.7
Date: Tue, 26 May 2020 02:31:52 +0000
Message-ID: <79073.rc430126963@nixpkgs.nixlore.dev>
In-Reply-To: <79073.patch.d1cef6e6ebbe@nixpkgs.nixlore.dev>
References: <79073@nixpkgs.nixlore.dev> <79073.patch.d1cef6e6ebbe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79073#discussion_r430126963
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/chatterino2/darwin-frameworks.patch b/pkgs/applications/networking/instant-messengers/chatterino2/darwin-frameworks.patch
> @@ -0,0 +1,27 @@
> +Fix build on macOS.

Slight nit: the comment about the patch should go above the patch in the derivation, not inside the patch itself. The first place people look (or at least, the first place *I* look) for the reasoning behind a patch is in the derivation itself.
