From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fpm package does not depend on rpm
Date: Wed, 04 May 2016 08:04:18 +0000
Message-ID: <15177.c216773959@nixpkgs.nixlore.dev>
In-Reply-To: <15177@nixpkgs.nixlore.dev>
References: <15177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15177#issuecomment-216773959
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But certainly feel free to introduce the `rpm` dependency. `bundlerEnv` supports `postBuild` attribute.
