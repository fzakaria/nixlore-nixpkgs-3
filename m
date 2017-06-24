From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SDDM crashes with multiple monitors
Date: Sat, 24 Jun 2017 04:27:38 +0000
Message-ID: <26791.c310813189@nixpkgs.nixlore.dev>
In-Reply-To: <26791@nixpkgs.nixlore.dev>
References: <26791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26791#issuecomment-310813189
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no such problem on the latest unstable on 2 physical machines with SDDM and plasm 5.10.

The only slightly related issue which has existed for quite some time is that ```ksplashqml``` sometimes causes the nouveau driver to crash during login. But on the machine with intel graphics there are no issues and no problems with the nvidia driver either.
