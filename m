From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Python: update pandas, and other packages
Date: Tue, 15 Mar 2016 11:13:16 +0000
Message-ID: <13870.c196768545@nixpkgs.nixlore.dev>
In-Reply-To: <13870@nixpkgs.nixlore.dev>
References: <13870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13870#issuecomment-196768545
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some time ago there was a discussion about keeping some older versions of
numpy, scipy and pandas. The reason being that sometimes behaviour changed
or bugs were introduced. Numpy updates occasionally broke Scipy. And also
in the case of a Pandas update, the Darwin Nix expression broke several
times now.

I am now keeping one older version in, so that people will always have one
working version.
On Mar 15, 2016 7:00 AM, "Lancelot SIX" notifications@github.com wrote:

> Is there a strong reason to keep pandas_17? It is never used as a
> dependency here. From a maintenance point of view, having only one version
> within nixpkgs seems easier. Keeping multiple versions can make sense if a
> recent version of the lib breaks existing software, but it do not seem to
> be applicable here.
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/13870#issuecomment-196765853
