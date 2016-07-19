From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fftw: 3.3.4 -> 3.3.5
Date: Tue, 19 Jul 2016 18:02:32 +0000
Message-ID: <17112.c233715848@nixpkgs.nixlore.dev>
In-Reply-To: <17112@nixpkgs.nixlore.dev>
References: <17112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17112#issuecomment-233715848
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO, fftw should make a release then.

I think it's bad when distros have to package unreleased upstream versions to work around bugs in the latest releases... There should to be one policy per project: package latest release or package latest tip of VCS because the project _doesn't make releases_ (ideally update on each commit, because a commit "is a release"). Mixing the two is bad.
