From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: 0.4.5 -> 0.5.3
Date: Thu, 03 Aug 2017 04:01:44 +0000
Message-ID: <27861.c319861744@nixpkgs.nixlore.dev>
In-Reply-To: <27861@nixpkgs.nixlore.dev>
References: <27861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27861#issuecomment-319861744
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should also keep the old version, for the time being; I tried applying this to my branch where I'm building Envoy (https://github.com/NixOS/nixpkgs/pull/27629), but I get this failure with 0.5.3:

    ERROR: java.io.IOException: Could not read the crosstool configuration file 'CROSSTOOL file /tmp/nix-build-envoy-1.3.0.drv-0/envoy-v1.3.0-src/.home/.cache/bazel/_bazel_nixbld/cbe181aaebf3d7253cbcf6057028e514/external/local_config_cc/CROSSTOOL', because of a parser error (924:1: Expected identifier. Found '%')
