From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixed URL in bashmount package.
Date: Tue, 16 Sep 2014 12:24:57 +0000
Message-ID: <4112.c55734333@nixpkgs.nixlore.dev>
In-Reply-To: <4112@nixpkgs.nixlore.dev>
References: <4112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4112#issuecomment-55734333
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please use `fetchFromGitHub` instead. Using `fetchurl` on GitHub tarballs is not stable.
