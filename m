From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Tue, 14 Apr 2020 13:54:59 +0000
Message-ID: <85223.rc408155049@nixpkgs.nixlore.dev>
In-Reply-To: <85223.patch.0952336d1d04@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev> <85223.patch.0952336d1d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#discussion_r408155049
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme-issue-81842.nix b/nixos/tests/acme-issue-81842.nix
> @@ -0,0 +1,61 @@
> +# When nginx depends on a service that is slow to start up, requesting

Can this be moved somewhere into the other acme tests?

I doubt the test will be run if it's so disconnected.

Also, please address the TODOs.
