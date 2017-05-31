From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cmdliner: 0.9.8 -> 1.0.0, ocp-indent: 1.5.2 -> 1.6.0
Date: Wed, 31 May 2017 15:58:25 +0000
Message-ID: <26195.c305233358@nixpkgs.nixlore.dev>
In-Reply-To: <26195@nixpkgs.nixlore.dev>
References: <26195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26195#issuecomment-305233358
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `bap`. Please revert.

We should keep the old version as long as other packages depend on it. The two versions can live side by side under different attribute paths.
