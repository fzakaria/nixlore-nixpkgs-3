From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fix firefox 60
Date: Sun, 25 Aug 2019 18:17:27 +0000
Message-ID: <67426.c524652256@nixpkgs.nixlore.dev>
In-Reply-To: <67426@nixpkgs.nixlore.dev>
References: <67426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67426#issuecomment-524652256
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should we arrange for that to be the default when building rust in nixpkgs? Failing builds due to warnings seems liable to be a source of constant churn otherwise, for the same reasons why `-Werror` should never be passed to a C/C++ compiler for distribution builds.
