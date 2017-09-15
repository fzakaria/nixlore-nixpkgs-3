From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Setting -u in stdenv to catch invalid variables
Date: Fri, 15 Sep 2017 03:47:40 +0000
Message-ID: <29296.c329672629@nixpkgs.nixlore.dev>
In-Reply-To: <29296@nixpkgs.nixlore.dev>
References: <29296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29296#issuecomment-329672629
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Surely it wouldn't be that noisy to change references to ```configureFlags``` and the likes to `${configureFlags:-""}`. Or am I grossly underestimating this?
