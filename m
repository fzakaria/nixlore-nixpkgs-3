From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing pip in virtual env when using venv module from python3.withPackages
Date: Thu, 12 Mar 2020 08:39:56 +0000
Message-ID: <79702.c598069016@nixpkgs.nixlore.dev>
In-Reply-To: <79702@nixpkgs.nixlore.dev>
References: <79702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/79702#issuecomment-598069016
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`venv` invokes by default `ensurepip` but we build our interpreters without `ensurepip` because we provide `pip` as separate packages instead.
