From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Random test failures in nixos.tests.boot.biosUsb
Date: Wed, 31 Aug 2016 08:12:11 +0000
Message-ID: <15690.c243691004@nixpkgs.nixlore.dev>
In-Reply-To: <15690@nixpkgs.nixlore.dev>
References: <15690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15690#issuecomment-243691004
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobvanderlinden we could set `requiredSystemFeatures = [ "big-parallel" ];`. @edolstra opinions?
