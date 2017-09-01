From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkDerivation: fix hardening flags check
Date: Fri, 01 Sep 2017 01:00:37 +0000
Message-ID: <28806.c326459299@nixpkgs.nixlore.dev>
In-Reply-To: <28806@nixpkgs.nixlore.dev>
References: <28806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28806#issuecomment-326459299
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message now looks like:

> error: evaluation aborted with the following error message: ‘mkDerivation was called with unsupported hardening flags: { "erroneousHardeningFlags" = [ [ "fortify" ] ]; "hardeningDisable" = [ "format" [ "fortify" ] ]; "hardeningEnable" = [  ]; "supportedHardeningFlags" = [ "fortify" "stackprotector" "pie" "pic" "strictoverflow" "format" "relro" "bindnow" ]; }’
> (use ‘--show-trace’ to show detailed location information)
