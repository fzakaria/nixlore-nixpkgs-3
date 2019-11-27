From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Wed, 27 Nov 2019 05:25:16 +0000
Message-ID: <73097.rc351100697@nixpkgs.nixlore.dev>
In-Reply-To: <73097.rc350908622@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.rc350908622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r351100697
X-GitHub-Login: andrew-d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-bazel-package/default.nix b/pkgs/build-support/build-bazel-package/default.nix
> @@ -4,10 +4,20 @@
> [...]
> +  name
> +, bazelFlags ? []
> +, bazelBuildFlags ? []
> +, bazelFetchFlags ? []
> +, bazelTarget
> +, buildAttrs
> +, fetchAttrs
> +, removeRulesCC ? true

Done in #74013
