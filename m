From: "andrew-d" <andrew-d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildBazelPackage: allow specifying whether to remove rules_cc
Date: Wed, 27 Nov 2019 05:24:53 +0000
Message-ID: <74013.rc351100636@nixpkgs.nixlore.dev>
In-Reply-To: <74013.rc350909092@nixpkgs.nixlore.dev>
References: <74013@nixpkgs.nixlore.dev> <74013.rc350909092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74013#discussion_r351100636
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

@Profpatsch - done!
