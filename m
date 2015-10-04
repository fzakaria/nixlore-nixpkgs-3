From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] viewnior: 1.4 -> 1.5
Date: Sun, 04 Oct 2015 09:08:48 +0000
Message-ID: <10224.c145329289@nixpkgs.nixlore.dev>
In-Reply-To: <10224@nixpkgs.nixlore.dev>
References: <10224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10224#issuecomment-145329289
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you please use `fetchzip` or `fetchFromGitHub` instead of `fetchurl`? github archives are known to be non-deterministic. Thank you.
