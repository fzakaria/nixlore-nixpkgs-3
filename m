From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add .overrideDerivation and .overrideAttrs to packages created with callPackages
Date: Tue, 03 Jan 2017 21:35:23 +0000
Message-ID: <18455.c270231448@nixpkgs.nixlore.dev>
In-Reply-To: <18455@nixpkgs.nixlore.dev>
References: <18455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18455#issuecomment-270231448
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead we should rather add `overrideAttrs` since that's preferred now (and lazy).
