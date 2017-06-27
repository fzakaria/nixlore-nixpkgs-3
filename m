From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Datadog: package update + module refactoring
Date: Tue, 27 Jun 2017 06:55:46 +0000
Message-ID: <26350.rc124190892@nixpkgs.nixlore.dev>
In-Reply-To: <26350.rc124118930@nixpkgs.nixlore.dev>
References: <26350@nixpkgs.nixlore.dev> <26350.rc124118930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26350#discussion_r124190892
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/trace-deps.nix b/pkgs/tools/networking/dd-agent/trace-deps.nix
> @@ -0,0 +1,73 @@
> +[ { goPackagePath = "github.com/cihub/seelog";

It was written by hand as I couldn't get go2nix to work on their setup as they use Rake or something and I'm not a Go guy to try and figure it out.
