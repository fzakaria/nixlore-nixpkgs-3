From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: collision between texlive and asymptote
Date: Fri, 22 Sep 2017 19:14:46 +0000
Message-ID: <29671.c331536420@nixpkgs.nixlore.dev>
In-Reply-To: <29671@nixpkgs.nixlore.dev>
References: <29671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29671#issuecomment-331536420
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm imagining that the asymptote package should either avoid installing the LaTeX module or to install at a lower priority. Personally I would prefer the former, seems to me sufficient to have the one from texlive.

Maintainer CC: @7c6f434c @peti
