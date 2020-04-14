From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/acme: Fix ordering of certificate requests (#81482)
Date: Tue, 14 Apr 2020 18:05:44 +0000
Message-ID: <85223.rc408334072@nixpkgs.nixlore.dev>
In-Reply-To: <85223.rc408155049@nixpkgs.nixlore.dev>
References: <85223@nixpkgs.nixlore.dev> <85223.rc408155049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85223#discussion_r408334072
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/acme-issue-81842.nix b/nixos/tests/acme-issue-81842.nix
> @@ -0,0 +1,61 @@
> +# When nginx depends on a service that is slow to start up, requesting

done
