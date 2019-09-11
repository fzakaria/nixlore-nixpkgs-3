From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: use `patchelf --print-interpreter` instead of `isELFExec`
Date: Wed, 11 Sep 2019 19:42:22 +0000
Message-ID: <68513.c530535267@nixpkgs.nixlore.dev>
In-Reply-To: <68513@nixpkgs.nixlore.dev>
References: <68513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68513#issuecomment-530535267
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Am I correct that scripts won't be patched then? I proposed to patch those as well in https://github.com/NixOS/nixpkgs/pull/65372.
