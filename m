From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add buildPythonPackage.overridePythonPackage method.
Date: Wed, 09 Aug 2017 14:22:48 +0000
Message-ID: <26155.c321270459@nixpkgs.nixlore.dev>
In-Reply-To: <26155@nixpkgs.nixlore.dev>
References: <26155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26155#issuecomment-321270459
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh sorry that I didn't comment earlier, but wouldn't it be better to name this function `overrideAttrs`, for consistency with stdenv?
