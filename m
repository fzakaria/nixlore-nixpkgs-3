From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: numpy-mkl: undefined symbol: omp_get_num_procs
Date: Tue, 23 Oct 2018 16:42:38 +0000
Message-ID: <48876.c432326016@nixpkgs.nixlore.dev>
In-Reply-To: <48876@nixpkgs.nixlore.dev>
References: <48876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48876#issuecomment-432326016
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. I did see this with sklearn. It seems we need to improve it in numpy then. If I recall correctly we should add openmp.
