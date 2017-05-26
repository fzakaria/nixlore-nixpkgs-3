From: "womfoo" <womfoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloudmonkey: init at 5.3.3 with related dependency argcomplete: init at 1.8.2
Date: Fri, 26 May 2017 23:48:25 +0000
Message-ID: <26124.rc118806118@nixpkgs.nixlore.dev>
In-Reply-To: <26124.rc118786156@nixpkgs.nixlore.dev>
References: <26124@nixpkgs.nixlore.dev> <26124.rc118786156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26124#discussion_r118806118
X-GitHub-Login: womfoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/cloudmonkey/default.nix b/pkgs/tools/virtualization/cloudmonkey/default.nix
> @@ -0,0 +1,25 @@
> +{ python2Packages, lib }:

I'm mostly a python user rather than a developer and couldn't find where to enable the tests for cloudmonkey (nothing in the repo or its [setup.py](https://github.com/apache/cloudstack-cloudmonkey/blob/master/setup.py)). Any pointers?
