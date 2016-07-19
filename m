From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: 3.3.4 -> 3.3.5
Date: Tue, 19 Jul 2016 18:05:21 +0000
Message-ID: <17112.c233716638@nixpkgs.nixlore.dev>
In-Reply-To: <17112@nixpkgs.nixlore.dev>
References: <17112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17112#issuecomment-233716638
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@magnetophon opened an issue with a request for a release, https://github.com/FFTW/fftw3/issues/64.

Due to the importance of FFTW I don't think we should update it to an unreleased version. We could maybe have a fftw-git? Audio applications that directly depend on FFTW might use fftw-git then.
