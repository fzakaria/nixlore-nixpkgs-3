From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] manual: automatically generate modules documentation
Date: Mon, 09 May 2016 05:58:12 +0000
Message-ID: <15025.c217781853@nixpkgs.nixlore.dev>
In-Reply-To: <15025@nixpkgs.nixlore.dev>
References: <15025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15025#issuecomment-217781853
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nbp Sorry for the late reply, I just noticed your comment today.
I added a commit that move the top level `meta` attribute into `config` in `unifyModuleSyntax`.
