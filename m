From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ibus-setup-hangul in ibus-hangul not working
Date: Fri, 01 Sep 2017 13:35:15 +0000
Message-ID: <27619.c326581541@nixpkgs.nixlore.dev>
In-Reply-To: <27619@nixpkgs.nixlore.dev>
References: <27619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27619#issuecomment-326581541
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same problem appears with anthy, and directly adding the same pyEnv to buildInputs like 6dc4b5229bd85156169be39be376bb85a5fccd0f did in ibus definitely fixes the build fails (tested with both anthy and hangul), but the python environment isn't propagated by itself.
