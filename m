From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra evals of nixpkgs:trunk fail (heap size error)
Date: Fri, 10 Aug 2018 12:47:06 +0000
Message-ID: <44354.c412071911@nixpkgs.nixlore.dev>
In-Reply-To: <44354@nixpkgs.nixlore.dev>
References: <44354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44354#issuecomment-412071911
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/hydra/commit/4dca8fe14d3f782bdf927f37efce722acefffff3 introduced some  gradual heap size increase 3 days ago. That seems to have somehow improved the situation for `trunk` but not for `trunk-combined`.
