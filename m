From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Mon, 13 Apr 2020 23:56:45 +0000
Message-ID: <50286.c613153293@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-613153293
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason I am fetching the extensions separately is that `fetchFromGitLab` does not support submodules :crying_cat_face: Hopefully, we will be able to use more predictable URL once the final version is released.
