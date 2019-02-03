From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 16:18:53 +0000
Message-ID: <55129.rc253308527@nixpkgs.nixlore.dev>
In-Reply-To: <55129.rc253308091@nixpkgs.nixlore.dev>
References: <55129@nixpkgs.nixlore.dev> <55129.rc253308091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129#discussion_r253308527
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchsvnssh/default.nix b/pkgs/build-support/fetchsvnssh/default.nix
> @@ -1,4 +1,4 @@
> -{stdenvNoCC, subversion, sshSupport ? false, openssh ? null, expect}: 
> +{stdenvNoCC, subversion, sshSupport ? true, openssh ? null, expect}:

In theory: no preference, in practice: it usually it is not in most other expressions.
